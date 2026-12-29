#!/usr/bin/env python3
"""
Regenerates the mob-head data used by the "Taxidermist" advancement and the
"All Mob Heads" help page.

This reads the *current* pack loot tables directly from
`data/pandamium/loot_table/items/heads/mobs` and writes:

  1. data/pandamium/advancement/pandamium/mob_heads/obtain_every_mob_head.json
     - criteria for every obtainable mob head, sorted by `mob_head.entity` then
       `mob_head.type`. Excludes ender_dragon, christmas mobs, flying_eyeball,
       the ghastling and all sound-variant heads.

  2. data/pandamium/function/triggers/help/list_all/mob_heads.mcfunction
     - the "All Mob Heads" help dialog sprite list. Sorted by `mob_head.entity`
       then `mob_head.type`, with the current textures from the loot table.
       Icons are laid out in a fixed grid (16 per row). Sound variants and the
       ghastling are excluded here too, but the ender_dragon and christmas mobs
       are kept in this help menu.

  3. data/pandamium/function/triggers/help.advancements/get_advancement_progress/obtain_every_mob_head.mcfunction
     - the advancement-progress list, in the same order and with the same
       exclusions as the advancement.

  4. Refreshes the Taxidermist icon in the Advancement Help dialog main menu.

Run from the datapack root:

    python3 tools/generate_mob_head_data.py
"""

import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

LOOT_DIR = os.path.join(
    ROOT, "data", "pandamium", "loot_table", "items", "heads", "mobs",
)
ADV_PATH = os.path.join(
    ROOT, "data", "pandamium", "advancement", "pandamium", "mob_heads",
    "obtain_every_mob_head.json",
)
HELP_LIST_PATH = os.path.join(
    ROOT, "data", "pandamium", "function", "triggers", "help", "list_all",
    "mob_heads.mcfunction",
)
PROGRESS_PATH = os.path.join(
    ROOT, "data", "pandamium", "function", "triggers", "help.advancements",
    "get_advancement_progress", "obtain_every_mob_head.mcfunction",
)
HELP_MENU_PATH = os.path.join(
    ROOT, "data", "pandamium", "function", "triggers", "help.advancements",
    "dialog", "main_menu.mcfunction",
)

ADVANCEMENT_ID = "pandamium:pandamium/mob_heads/obtain_every_mob_head"
# Excluded from the advancement / progress list only (still shown in the help menu).
ADV_EXCLUDED_DIRS = {"christmas_mobs", "ender_dragon"}
ADV_EXCLUDED_TYPES = {"flying_eyeball"}
# Excluded everywhere: sound variants, the ghastling and any non mob_head loot tables.
EXCLUDED_EVERYWHERE_TYPES = {"ghastling", "killer_bunny"}

# Vanilla mob heads are 3D skull items, not retextured player heads, so they
# have no profile texture in their loot table. The help list is a text dialog
# that can only show a player-head face, so fall back to these skin textures.
VANILLA_HEAD_TEXTURES = {
    'creeper/creeper': 'eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMzlhYWZlZjcyMmY3ZTlkODllZTE3NWFjZWM1ZmJlZmJlNWMwYTJkMDA5YWI3ZTU5NDBjMGEyMDZhMDEzZGNkIn19fQ==',
    'piglin/piglin': 'eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODFhZmQ4NTM5MTE4MmE5ZjlkZTRmY2UyOWVhZjAyNTE0Y2MyZTA0NDgxNTc3ZGE1ZWRlYjU4YjE3ZTc1NzEzNSJ9fX0=',
    'skeleton/skeleton': 'eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTVjYjA5MTQ1Zjk5ZDBmNDgxNGVhN2Y5Zjc0NzJkOWQ3YzYxNjUwMTIxNmRkZDEyM2RhYjBhZGE4NDVmMmI5In19fQ==',
    'wither_skeleton/wither_skeleton': 'eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZTY0MTMzNjU3MjIwOTQ3NTNiZTJhOTZhMDhjMWU5N2IzMzExYjBkNzk1ZWVlMTRkYmEyNWQ5Njk2Zjc1Yzk1OCJ9fX0=',
    'zombie/zombie': 'eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZTdmMzMxYTRlYTk2OGIyNWYwYjZmYzQzMjBkMWMwMDA2YmYwYzg5MjgyYmQyZjg0ZDJmNTZjNGMyMzdmMGNmYSJ9fX0=',
}
HELP_LIST_PER_ROW = 16


def rel_loot_paths():
    """Return {relpath: path} for every mob-head loot table under the mobs dir.

    Only files whose custom data actually has `id:"mob_head"` are returned, so
    non-head loot tables that happen to live in this folder are skipped.
    """
    out = {}
    for dirpath, _dirnames, filenames in os.walk(LOOT_DIR):
        for filename in filenames:
            if not filename.endswith(".json"):
                continue
            path = os.path.join(dirpath, filename)
            rel = os.path.relpath(path, LOOT_DIR).replace(os.sep, "/")[:-5]
            out[rel] = path
    return out


def load_loot(path):
    with open(path, "r", encoding="utf-8") as f:
        return json.load(f)


def get_item_name(loot):
    """Return the item id used by this loot table (e.g. minecraft:player_head)."""
    for pool in loot.get("pools", []):
        for entry in pool.get("entries", []):
            if entry.get("name"):
                return entry["name"]
    return "minecraft:player_head"


def get_custom_data_tag(loot):
    """Return the raw set_custom_data tag string (or "")."""
    for pool in loot.get("pools", []):
        for entry in pool.get("entries", []):
            for modifier in entry.get("modifier", []):
                if modifier.get("type") == "minecraft:set_custom_data":
                    return modifier.get("tag", "")
    return ""


def parse_mob_head_body(tag):
    """Extract the `mob_head:{...}` body from a custom-data tag."""
    match = re.search(r"mob_head:\{([^{}]*)\}", tag)
    if not match:
        return None
    return match.group(1).replace("\\", "")


def get_mob_head_type(loot):
    """Extract mob_head.type from the set_custom_data modifier tag."""
    body = parse_mob_head_body(get_custom_data_tag(loot))
    if not body:
        return None
    match = re.search(r"type:['\"]?([^,'\"}\s]+)", body)
    return match.group(1) if match else None


def get_mob_head_entity(loot):
    """Extract mob_head.entity from the set_custom_data modifier tag."""
    body = parse_mob_head_body(get_custom_data_tag(loot))
    if not body:
        return None
    match = re.search(r"entity:['\"]?([^,'\"}\s]+)", body)
    return match.group(1) if match else None


def get_has_sound_variant(loot):
    """Return True when mob_head.has_sound_variant is 1."""
    body = parse_mob_head_body(get_custom_data_tag(loot))
    if not body:
        return False
    match = re.search(r"has_sound_variant:(\d+)", body)
    return bool(match and match.group(1) == "1")


def get_sound_variant(loot):
    """Return the value of mob_head.sound_variant (e.g. "classic", "picky",
    "moody"). Uses a word boundary so `sound_variant` is not confused with
    `has_sound_variant`."""
    body = parse_mob_head_body(get_custom_data_tag(loot))
    if not body:
        return None
    match = re.search(r"(?<![A-Za-z0-9_])sound_variant:['\"]?([^,'\"}\s]+)", body)
    return match.group(1) if match else None


def is_sound_variant_variant(loot):
    """True for non-default sound variants (has_sound_variant:1 and
    sound_variant is not the classic/default one).

    The classic sound variant of a mob (e.g. chicken/chicken) is kept; the
    alternate ones (chicken_picky, cow_moody, cat_royal/*, wolf_angry/*,
    pig_big/*, pig_mini/*, evoker_wololo, ...) are dropped.
    """
    if not get_has_sound_variant(loot):
        return False
    return get_sound_variant(loot) != "classic"


def get_texture(loot):
    """Extract the skin texture URL from set_components profile."""
    for pool in loot.get("pools", []):
        for entry in pool.get("entries", []):
            for modifier in entry.get("modifier", []):
                if modifier.get("type") == "minecraft:set_components":
                    components = modifier.get("components", {})
                    profile = components.get("minecraft:profile", {})
                    for prop in profile.get("properties", []):
                        if prop.get("name") == "textures":
                            return prop.get("value")
    return None


def get_display_name(loot):
    """Extract the human-readable name from the set_name modifier."""
    for pool in loot.get("pools", []):
        for entry in pool.get("entries", []):
            for modifier in entry.get("modifier", []):
                if modifier.get("type") == "minecraft:set_name":
                    parts = []
                    for part in modifier.get("name", []):
                        if isinstance(part, str):
                            parts.append(part)
                        elif isinstance(part, dict) and "text" in part:
                            parts.append(part["text"])
                    return "".join(parts)
    return None


def is_adv_excluded(rel, loot):
    """True when this head is excluded from the advancement/progress list."""
    if rel.split("/")[0] in ADV_EXCLUDED_DIRS:
        return True
    if get_mob_head_type(loot) in ADV_EXCLUDED_TYPES:
        return True
    return False


def is_excluded_everywhere(rel, loot):
    """True for heads that should not appear anywhere: sound variants, the
    ghastling, and anything that is not a mob_head."""
    if "mob_head:" not in get_custom_data_tag(loot):
        return True
    if is_sound_variant_variant(loot):
        return True
    if get_mob_head_type(loot) in EXCLUDED_EVERYWHERE_TYPES:
        return True
    return False


def sort_key(rel, loot):
    """Sort on mob_head.entity then mob_head.type (falling back to the path)."""
    entity = get_mob_head_entity(loot) or rel
    typ = get_mob_head_type(loot) or rel
    return (entity, typ, rel)


def collect_heads():
    """Return (adv_heads, help_heads) as ordered lists of (rel, path, loot).

    Both are sorted by mob_head.entity then mob_head.type.
    """
    rows = []
    for rel, path in rel_loot_paths().items():
        loot = load_loot(path)
        if is_excluded_everywhere(rel, loot):
            continue
        rows.append((rel, path, loot))
    rows.sort(key=lambda row: sort_key(row[0], row[2]))
    adv_heads = [
        row for row in rows if not is_adv_excluded(row[0], row[2])
    ]
    return adv_heads, rows


# ---------------------------------------------------------------------------
# 1. Advancement (Taxidermist)
# ---------------------------------------------------------------------------

def criterion_for(variant, loot):
    head_type = get_mob_head_type(loot) or variant
    item_name = get_item_name(loot)
    return {
        "trigger": "minecraft:inventory_changed",
        "conditions": {
            "items": [
                {
                    "items": item_name,
                    "predicates": {
                        "minecraft:custom_data": (
                            "{pandamium:{mob_head:{type:'" + head_type + "'}}}"
                        )
                    }
                }
            ]
        }
    }


def build_advancement(adv_heads):
    with open(ADV_PATH, "r", encoding="utf-8") as f:
        adv = json.load(f)

    criteria = {}
    for rel, _path, loot in adv_heads:
        variant = get_mob_head_type(loot) or rel.replace("/", "_")
        criteria[variant] = criterion_for(variant, loot)

    adv["criteria"] = criteria
    return adv


# ---------------------------------------------------------------------------
# 2. help/list_all/mob_heads.mcfunction
# ---------------------------------------------------------------------------

def diagnostic(heads):
    """Return a short "folder/folder/folder/..." string from the hover texts."""
    return "/".join(rel.split("/")[0] for rel, _p, _l in heads)


def build_help_list(help_heads):
    chunks = [
        'data modify storage pandamium:local functions."pandamium:triggers/help/main".items set value []',
        'data modify storage pandamium:local functions."pandamium:triggers/help/main".items append value ""',
    ]

    for idx, (rel, path, loot) in enumerate(help_heads):
        texture = get_texture(loot) or VANILLA_HEAD_TEXTURES.get(rel)
        sprite = (
            '{type:"object",object:"player",player:{properties:['
            '{name:"textures",value:"' + texture + '"}]},'
        )
        chunks.append(
            'data modify storage pandamium:local functions."pandamium:triggers/help/main".items '
            'append value ' + sprite
            + f'hover_event:{{action:"show_text",value:"{rel}"}}}}'
        )
        if idx < len(help_heads) - 1:
            if (idx + 1) % HELP_LIST_PER_ROW == 0:
                chunks.append(
                    'data modify storage pandamium:local functions."pandamium:triggers/help/main".items append value "\\n\\n"'
                )
            else:
                chunks.append(
                    'data modify storage pandamium:local functions."pandamium:triggers/help/main".items append value "     "'
                )

    chunks.append(
        'data modify storage pandamium:local functions."pandamium:triggers/help/main".items append value "\\n\\n"'
    )

    chunks.extend([
        'data modify storage pandamium:local functions."pandamium:triggers/help/*".dialog set value {\\',
        '  "type": "minecraft:notice",\\',
        '  "title": "All Mob Heads",\\',
        '  "body": [\\',
        '    {\\',
        '      "type": "minecraft:plain_message",\\',
        '      "contents": [],\\',
        '      "width": 500\\',
        '    }\\',
        '  ],\\',
        '  "pause": false,\\',
        '  "after_action": "none",\\',
        '  "action": { \\',
        '    "label": "Done", \\',
        '    "action": { \\',
        '      "type": "minecraft:run_command", \\',
        '      "command": "trigger help set 12" \\',
        '    } \\',
        '  } \\',
        '}',
        'data modify storage pandamium:local functions."pandamium:triggers/help/*".dialog.body[0].contents append from storage pandamium:local functions."pandamium:triggers/help/main".items[]',
        'function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/help/*"',
        'data remove storage pandamium:local functions."pandamium:triggers/help/main"',
    ])
    return "\n".join(chunks) + "\n"


# ---------------------------------------------------------------------------
# 3. get_advancement_progress/obtain_every_mob_head.mcfunction
# ---------------------------------------------------------------------------

def build_progress_function(adv_heads):
    lines = []
    lines.append(f"scoreboard players set <goal> variable {len(adv_heads)}")
    lines.append(
        'data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".missing set value []'
    )
    lines.append("")

    for rel, _path, loot in adv_heads:
        variant = get_mob_head_type(loot) or rel.replace("/", "_")
        texture = get_texture(loot)
        name = get_display_name(loot) or variant
        if name.endswith(" Head"):
            name = name[:-5]
        item_name = get_item_name(loot)
        if not texture:
            # Vanilla heads have no profile texture in their loot table; use the
            # same player-head skin as the help menu so the icon matches.
            texture = VANILLA_HEAD_TEXTURES.get(rel)
        if texture:
            item_json = '{"id": "minecraft:player_head", "components": {"minecraft:profile": {"id": [-1066432250, 1284131089, -1674974691, -1122325630], "properties": [{"name": "textures", "value": "' + texture + '"}]}}}'
        else:
            item_json = '{"id": "' + item_name + '"}'
        predicate = (
            '{type:"minecraft:entity_properties",entity:"this",predicate:'
            '{"minecraft:type_specific/player":{advancements:'
            '{"' + ADVANCEMENT_ID + '":{"' + variant + '":false}}}}}'
        )
        lines.append(
            f'execute if predicate {predicate} run data modify storage '
            f'pandamium:local functions."pandamium:triggers/help.advancements/main".missing '
            f'append value {{type:"minecraft:item",item:{item_json},'
            f'show_decoration:false,show_tooltip:false,'
            f'description:{{text:"",extra:["{name}"],'
            f'hover_event:{{action:"show_text",value:"{rel}"}}}}}}'
        )

    lines.append(
        'execute store result score <total_missing> variable if data storage '
        'pandamium:local functions."pandamium:triggers/help.advancements/main".missing[]'
    )
    lines.append(
        "scoreboard players operation <total_completed> variable = <goal> variable"
    )
    lines.append(
        "scoreboard players operation <total_completed> variable -= <total_missing> variable"
    )
    return "\n".join(lines) + "\n"


# ---------------------------------------------------------------------------
# 4. help.advancements dialog main_menu first action icon (current texture)
# ---------------------------------------------------------------------------

ICON_ACTION_RE = re.compile(
    r'(# Taxidermist\n\nfunction pandamium:triggers/help\.advancements/get_advancement_progress/obtain_every_mob_head\n\n)'
    r'data modify storage pandamium:local functions\."pandamium:triggers/help\.advancements/\*"\.dialog\.actions append value '
    r'\{label:\{player:\{properties:\[\{name:"textures",value:"[^"]+"\}\]\}\},[^\n]*\n'
)


def build_help_menu(adv, current_text):
    texture = adv["display"]["icon"]["components"]["minecraft:profile"]["properties"][0]["value"]
    new_line = (
        'data modify storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.actions '
        'append value {label:{player:{properties:[{name:"textures",value:"'
        + texture
        + '"}]}},tooltip:{text:"Collect every Custom Mob Head using charged creepers",color:"dark_purple",'
        'extra:[{text:"\\n(except the Ender Dragon Head)",color:"gray"}]},'
        'action:{type:"run_command",command:"trigger help.advancements set 102"},width:20}\n'
    )
    new, n = ICON_ACTION_RE.subn(lambda m: m.group(1) + new_line, current_text, count=1)
    if n != 1:
        raise RuntimeError(
            f"could not locate the Taxidermist action icon line in {HELP_MENU_PATH}"
        )
    return new


def main():
    if not os.path.isdir(LOOT_DIR):
        sys.exit(f"loot dir not found: {LOOT_DIR}")

    adv_heads, help_heads = collect_heads()
    adv = build_advancement(adv_heads)

    with open(ADV_PATH, "w", encoding="utf-8") as f:
        json.dump(adv, f, indent="\t", ensure_ascii=False)
        f.write("\n")
    print(f"wrote {ADV_PATH} ({len(adv['criteria'])} criteria)")

    help_list = build_help_list(help_heads)
    with open(HELP_LIST_PATH, "w", encoding="utf-8") as f:
        f.write(help_list)
    print(f"wrote {HELP_LIST_PATH} ({len(help_heads)} heads)")

    progress = build_progress_function(adv_heads)
    with open(PROGRESS_PATH, "w", encoding="utf-8") as f:
        f.write(progress)
    print(f"wrote {PROGRESS_PATH}")

    with open(HELP_MENU_PATH, "r", encoding="utf-8") as f:
        help_menu = f.read()
    help_menu = build_help_menu(adv, help_menu)
    with open(HELP_MENU_PATH, "w", encoding="utf-8") as f:
        f.write(help_menu)
    print(f"wrote {HELP_MENU_PATH}")


if __name__ == "__main__":
    main()

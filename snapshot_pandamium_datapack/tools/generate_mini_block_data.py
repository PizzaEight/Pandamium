#!/usr/bin/env python3
"""
Regenerates the mini-block data used by "Minicraft: Pandamium Edition".

This replaces the outdated generate.py files in the pack (which still use the
removed `recipe_id` field and old script APIs). It reads the *current* pack
format directly and writes:

  1. data/pandamium/advancement/pandamium/mini_blocks/craft_every_mini_block.json
     - criteria for every obtainable mini-block recipe (sorted by
       mini_block.item then mini_block.type).

  2. data/pandamium/function/triggers/help.advancements/get_advancement_progress/craft_every_mini_block.mcfunction
     - one predicate+append line per criterion, with the exact item component
       data copied from the recipe, so the progress list always matches the
       advancement and uses the current textures. The icon count is forced
       to 1 so icons never display a stack amount.

  3. data/pandamium/function/triggers/help/list_all/mini_blocks.mcfunction
     - the "All Mini Blocks" help dialog sprite list: every obtainable
       mini-block, sorted by mini_block.item then mini_block.type, with the
       current textures and display names taken from the recipe result. Icons are laid out in a fixed grid
       (16 per row, same as the Advancement Progress grid). Unobtainable
       mini-blocks (spawner, vault, trial spawner, ...) are listed by their
       own help menu (traded_mini_blocks.mcfunction) and excluded here.

  4. data/pandamium/function/triggers/help.advancements/dialog/main_menu.mcfunction
     - refreshes the 20x20 "Minicraft: Pandamium Edition" icon in the
       Advancement Help dialog with the current icon from the advancement.

Run from the datapack root:

    python3 tools/generate_mini_block_data.py
"""

import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

RECIPE_DIR = os.path.join(ROOT, "data", "pandamium", "recipe", "mini_blocks")
ADV_PATH = os.path.join(
    ROOT, "data", "pandamium", "advancement", "pandamium", "mini_blocks",
    "craft_every_mini_block.json",
)
PROGRESS_PATH = os.path.join(
    ROOT, "data", "pandamium", "function", "triggers", "help.advancements",
    "get_advancement_progress", "craft_every_mini_block.mcfunction",
)
HELP_LIST_PATH = os.path.join(
    ROOT, "data", "pandamium", "function", "triggers", "help", "list_all",
    "mini_blocks.mcfunction",
)
HELP_MENU_PATH = os.path.join(
    ROOT, "data", "pandamium", "function", "triggers", "help.advancements",
    "dialog", "main_menu.mcfunction",
)

ADVANCEMENT_ID = "pandamium:pandamium/mini_blocks/craft_every_mini_block"


def rel_recipe_paths():
    """Return {criterion: path} for every mini-block recipe, sorted."""
    out = {}
    for dirpath, _dirnames, filenames in os.walk(RECIPE_DIR):
        for filename in filenames:
            if not filename.endswith(".json"):
                continue
            path = os.path.join(dirpath, filename)
            rel = os.path.relpath(path, RECIPE_DIR)[:-5].replace(os.sep, "/")
            out[rel] = path
    return dict(sorted(out.items()))


def load_recipe(path):
    with open(path, "r", encoding="utf-8") as f:
        return json.load(f)


def is_obtainable(recipe):
    """Eligibility rules for the "Craft EVERY Mini-Block" advancement and
    the "All Mini Blocks" help list.

    - `__ignore__: true`      -> skipped (currently: dragon_egg).
    - `__obtainable__: false` -> skipped (spawner, vault, trial spawner,
                                 bedrock, jigsaw, ...; these are listed in the
                                 separate "Traded Mini Blocks" help menu).
    """
    if recipe.get("__ignore__") is True:
        return False
    if recipe.get("__obtainable__") is False:
        return False
    return True


def custom_data_body(recipe, marker):
    """Return the inner `{...}` body of the given custom-data root key."""
    data = (
        recipe.get("result", {})
        .get("components", {})
        .get("minecraft:custom_data", "")
    )
    match = re.search(marker + r":\{([^{}]*)\}", data)
    if not match:
        return None
    return match.group(1)


def mini_block_data(recipe):
    """Return (item, type) from the mini_block custom data."""
    body = custom_data_body(recipe, "mini_block")
    if not body:
        return None, None
    item_match = re.search(r"item:['\"]?([^,'\"}\s]+)", body)
    type_match = re.search(r"type:['\"]?([^,'\"}\s]+)", body)
    return (
        item_match.group(1) if item_match else None,
        type_match.group(1) if type_match else None,
    )


def mini_block_sort_key(recipe):
    """Sort on mini_block.item then mini_block.type."""
    item, typ = mini_block_data(recipe)
    return (item or "", typ or "")


def recipe_item(recipe):
    """Return the (id, components) of the recipe result with helper keys stripped."""
    result = dict(recipe["result"])
    result.pop("__obtainable__", None)
    result.pop("__ignore__", None)
    result.pop("__name__", None)
    return result


def mini_block_name(recipe):
    """Best-effort human readable name from the recipe's item_name component."""
    name = recipe["result"]["components"]["minecraft:item_name"]["with"][0]
    if isinstance(name, dict):
        return dict(name) if "bold" not in name else {k: v for k, v in name.items() if k != "bold"}
    return name


def criterion_name(criterion):
    """Hover text for a mini block: the recipe path (folder/file)."""
    return criterion


# ---------------------------------------------------------------------------
# 1. Advancement
# ---------------------------------------------------------------------------

def build_advancement(recipes):
    with open(ADV_PATH, "r", encoding="utf-8") as f:
        adv = json.load(f)

    rows = []
    for rel, path in recipes.items():
        recipe = load_recipe(path)
        if not is_obtainable(recipe):
            continue
        rows.append((rel, recipe))
    rows.sort(key=lambda row: mini_block_sort_key(row[1]))

    criteria = {}
    for rel, _recipe in rows:
        # The 26.x loader expects a single recipe id under "recipes"
        # ("recipe_id" is the old 1.20 format and would be rejected).
        criteria[rel] = {
            "trigger": "minecraft:recipe_crafted",
            "conditions": {"recipes": f"pandamium:mini_blocks/{rel}"},
        }

    adv["criteria"] = criteria
    return adv


# ---------------------------------------------------------------------------
# 2. get_advancement_progress/craft_every_mini_block.mcfunction
# ---------------------------------------------------------------------------

def snbt_text(obj):
    """Compact JSON text with unquoted keys (the style of the pack's commands)."""
    out = json.dumps(obj, separators=(",", ":"), ensure_ascii=False)
    return re.sub(r'"([A-Za-z0-9_]+)":', r'\1:', out)


def build_progress_function(adv, recipes):
    lines = []
    lines.append(f"scoreboard players set <goal> variable {len(adv['criteria'])}")
    lines.append(
        'data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".missing set value []'
    )
    lines.append("")

    for rel, _crit in adv["criteria"].items():
        recipe = load_recipe(recipes[rel])
        item = recipe_item(recipe)
        name = mini_block_name(recipe)
        predicate = (
            '{type:"minecraft:entity_properties",entity:"this",predicate:'
            '{"minecraft:type_specific/player":{advancements:'
            '{"' + ADVANCEMENT_ID + '":{"' + rel + '":false}}}}}'
        )
        # copy the item component data verbatim from the recipe so the icon,
        # name and texture always match the current mini-block definition.
        # The recipe result is embedded as plain JSON (same style as the
        # original file: `"id": "minecraft:player_head"`), the description
        # text is written SNBT-style like the original generator did.
        # The count is always forced to 1: some recipes (e.g. cake_slice)
        # produce 2 items, but the progress icon must never show a stack count.
        item["count"] = 1
        item_json = json.dumps(item)
        desc = snbt_text(name)
        lines.append(
            f'execute if predicate {predicate} run data modify storage '
            f'pandamium:local functions."pandamium:triggers/help.advancements/main".missing '
            f'append value {{type:"minecraft:item",item:{item_json},'
            f'show_decoration:false,show_tooltip:false,'
            f'description:{{text:"",extra:[{desc}],'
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
# 3. help/list_all/mini_blocks.mcfunction
# ---------------------------------------------------------------------------

# Number of mini-block icons per row in the "All Mini Blocks" help menu.
# The Advancement Progress grid (craft_every_mini_block_array.mcfunction) uses
# the same value (<array_per_row> = 16).
HELP_LIST_PER_ROW = 16


def build_help_list(recipes):
    """All obtainable mini blocks, sorted, current textures, 16 per row.

    The icons are laid out in a fixed grid, 16 per row (matching the
    Advancement Progress grid), separated by five spaces within a row and
    "\n\n" between rows.

    Unobtainable mini blocks (`__obtainable__: false`) are not shown here;
    they have their own "Traded Mini Blocks" menu.
    """
    chunks = [
        'data modify storage pandamium:local functions."pandamium:triggers/help/main".items set value []',
        'data modify storage pandamium:local functions."pandamium:triggers/help/main".items append value ""',
    ]

    obtainable = []
    rows = []
    for rel, path in recipes.items():
        recipe = load_recipe(path)
        if not is_obtainable(recipe):
            continue
        rows.append((rel, recipe))
    rows.sort(key=lambda row: mini_block_sort_key(row[1]))

    for rel, recipe in rows:
        texture = recipe["result"]["components"]["minecraft:profile"]["properties"][0]["value"]
        obtainable.append((rel, texture))

    for idx, (rel, texture) in enumerate(obtainable):
        chunks.append(
            'data modify storage pandamium:local functions."pandamium:triggers/help/main".items '
            f'append value {{type:"object",object:"player",player:{{properties:['
            f'{{name:"textures",value:"{texture}"}}]}},'
            f'hover_event:{{action:"show_text",value:"{rel}"}}}}'
        )
        if idx < len(obtainable) - 1:
            if (idx + 1) % HELP_LIST_PER_ROW == 0:
                chunks.append(
                    'data modify storage pandamium:local functions."pandamium:triggers/help/main".items append value "\\n\\n"'
                )
            else:
                chunks.append(
                    'data modify storage pandamium:local functions."pandamium:triggers/help/main".items append value "     "'
                )
    # trailing row break after the last icon
    chunks.append(
        'data modify storage pandamium:local functions."pandamium:triggers/help/main".items append value "\\n\\n"'
    )

    # Static dialog footer. The SNBT object is written across multiple command
    # lines using `\` line continuations, exactly like the other help dialogs
    # (see help/list_all/christmas_mini_blocks.mcfunction and
    # help.advancements/break_down_progress/craft_every_mini_block.mcfunction).
    chunks.extend([
        'data modify storage pandamium:local functions."pandamium:triggers/help/*".dialog set value {\\',
        '  "type": "minecraft:notice",\\',
        '  "title": "All Mini Blocks",\\',
        '  "body": [\\',
        '    {\\',
        '      "type": "minecraft:plain_message",\\',
        '      "contents": [],\\',
        '      "width": 500\\',
        '    }\\',
        '  ],\\',
        '  "pause": false,\\',
        '  "after_action": "none",\\',
        '  "action": {\\',
        '    "label": "Done",\\',
        '    "action": {\\',
        '      "type": "minecraft:run_command",\\',
        '      "command": "trigger help set 14"\\',
        '    }\\',
        '  }\\',
        '}',
        'data modify storage pandamium:local functions."pandamium:triggers/help/*".dialog.body[0].contents append from storage pandamium:local functions."pandamium:triggers/help/main".items[]',
        'function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/help/*"',
        'data remove storage pandamium:local functions."pandamium:triggers/help/main"',
    ])
    return "\n".join(chunks) + "\n"


# ---------------------------------------------------------------------------
# 4. help.advancements dialog main_menu first action icon (current texture)
# ---------------------------------------------------------------------------

ICON_ACTION_RE = re.compile(
    r'(# Minicraft: Pandamium Edition\n\nfunction pandamium:triggers/help\.advancements/get_advancement_progress/craft_every_mini_block\n\n)'
    r'data modify storage pandamium:local functions\."pandamium:triggers/help\.advancements/\*"\.dialog\.actions append value '
    r'\{label:\{player:\{properties:\[\{name:"textures",value:"[^"]+"\}\]\}\},[^\n]*\n'
)


def build_help_menu(adv, current_text):
    texture = adv["display"]["icon"]["components"]["minecraft:profile"]["properties"][0]["value"]
    new_line = (
        'data modify storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.actions '
        'append value {label:{player:{properties:[{name:"textures",value:"'
        + texture
        + '"}]}},tooltip:{text:"Craft EVERY* mini-block in a stonecutter",color:"dark_purple",'
          'extra:[{text:"\\n(except the Dragon Egg)",color:"gray"}]},'
          'action:{type:"run_command",command:"trigger help.advancements set 101"},width:20}\n'
    )
    new, n = re.subn(ICON_ACTION_RE, lambda m: m.group(1) + new_line, current_text, count=1)
    if n != 1:
        raise RuntimeError(
            f"could not locate the Minicraft action icon line in {HELP_MENU_PATH}"
        )
    return new


def main():
    if not os.path.isdir(RECIPE_DIR):
        sys.exit(f"recipe dir not found: {RECIPE_DIR}")

    recipes = rel_recipe_paths()
    adv = build_advancement(recipes)

    with open(ADV_PATH, "w", encoding="utf-8") as f:
        json.dump(adv, f, indent="\t", ensure_ascii=False)
        f.write("\n")
    print(f"wrote {ADV_PATH} ({len(adv['criteria'])} criteria)")

    progress = build_progress_function(adv, recipes)
    with open(PROGRESS_PATH, "w", encoding="utf-8") as f:
        f.write(progress)
    print(f"wrote {PROGRESS_PATH}")

    help_list = build_help_list(recipes)
    with open(HELP_LIST_PATH, "w", encoding="utf-8") as f:
        f.write(help_list)
    print(f"wrote {HELP_LIST_PATH}")

    with open(HELP_MENU_PATH, "r", encoding="utf-8") as f:
        help_menu = f.read()
    help_menu = build_help_menu(adv, help_menu)
    with open(HELP_MENU_PATH, "w", encoding="utf-8") as f:
        f.write(help_menu)
    print(f"wrote {HELP_MENU_PATH}")


if __name__ == "__main__":
    main()

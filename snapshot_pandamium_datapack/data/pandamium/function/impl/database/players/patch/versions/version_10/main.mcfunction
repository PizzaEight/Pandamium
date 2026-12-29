# Migration v10: convert legacy home names into the new text-component wrapper.
#
# Legacy name formats:
#   - plain string:  "Test Name"
#   - rich text:     {color:"#FF0000",extra:[...],text:"T",bold:1b,italic:0b}
# New format:        ["", [{<text component>}]]
#
# A name is already migrated when name[1] exists; those homes are left alone.
# This function takes no macro arguments and operates on the selected entry in
# storage pandamium.db.players:io (it is invoked as a plain call from
# patch/main.mcfunction, and with storage from legacy_versions.mcfunction).
# It is idempotent: safe to run repeatedly on the same data.

execute unless data storage pandamium.db.players:io selected.entry.data.homes run return 1

execute if data storage pandamium.db.players:io selected.entry.data.homes.1.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:1}
execute if data storage pandamium.db.players:io selected.entry.data.homes.2.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:2}
execute if data storage pandamium.db.players:io selected.entry.data.homes.3.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:3}
execute if data storage pandamium.db.players:io selected.entry.data.homes.4.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:4}
execute if data storage pandamium.db.players:io selected.entry.data.homes.5.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:5}
execute if data storage pandamium.db.players:io selected.entry.data.homes.6.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:6}
execute if data storage pandamium.db.players:io selected.entry.data.homes.7.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:7}
execute if data storage pandamium.db.players:io selected.entry.data.homes.8.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:8}
execute if data storage pandamium.db.players:io selected.entry.data.homes.9.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:9}
execute if data storage pandamium.db.players:io selected.entry.data.homes.10.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:10}
execute if data storage pandamium.db.players:io selected.entry.data.homes.11.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:11}
execute if data storage pandamium.db.players:io selected.entry.data.homes.12.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:12}
execute if data storage pandamium.db.players:io selected.entry.data.homes.13.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:13}
execute if data storage pandamium.db.players:io selected.entry.data.homes.14.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:14}
execute if data storage pandamium.db.players:io selected.entry.data.homes.15.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:15}
execute if data storage pandamium.db.players:io selected.entry.data.homes.16.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:16}
execute if data storage pandamium.db.players:io selected.entry.data.homes.17.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:17}
execute if data storage pandamium.db.players:io selected.entry.data.homes.18.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:18}
execute if data storage pandamium.db.players:io selected.entry.data.homes.19.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:19}
execute if data storage pandamium.db.players:io selected.entry.data.homes.20.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:20}
execute if data storage pandamium.db.players:io selected.entry.data.homes.21.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:21}
execute if data storage pandamium.db.players:io selected.entry.data.homes.22.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:22}
execute if data storage pandamium.db.players:io selected.entry.data.homes.23.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:23}
execute if data storage pandamium.db.players:io selected.entry.data.homes.24.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:24}
execute if data storage pandamium.db.players:io selected.entry.data.homes.25.name run function pandamium:impl/database/players/patch/versions/version_10/migrate_home {home_slot:25}
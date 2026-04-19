JP Bags gives players extra inventory weight when wearing a backpack (bag drawable).

The script checks the players current clothing (via illenium-appearance) and applies additional carry weight using ox_inventory. Different bags can give different weight bonuses depending on your config.

[Discord/ Support] -- Feel free to add me on discord, until I get something setup!

Install:
Drag and drop the folder into your resources folder (or equivalent) and ensure it in your server.cfg.
Make sure it starts after ox_inventory, qbx_core, illenium-appearance and ox_lib.
Tested with Qbox and CONFIRMED WORKING!

Notes:
This script reads the players bag drawable (component 5).
You must configure your bag IDs in config.lua.
Not all clothing packs use the same drawable IDs adjust accordingly.
Supports multiple bags with different weight bonuses.
Includes basic anti-spam protection for server events.
Uses ox_lib notifications

Example Config:
Config.Bags = {
    [4] = 15000,   -- +15kg
    [45] = 20000,  -- +20kg
    [86] = 10000,  -- +10kg
}

Dependencies:
ox_lib
ox_inventory
qbx_core
illenium-appearance
Support:
Buy Me a Coffee:

If you enjoy my work feel free to buy me a coffee

www.buymeacoffee.com/jayeepeegaming
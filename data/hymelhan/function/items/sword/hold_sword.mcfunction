advancement revoke @s only hymelhan:items/sword/hold_sword

execute store result storage hymelhan:global.items.sword poison_charges int 1 run scoreboard players get @s global.items.sword.poison_charges
function hymelhan:items/sword/display_charge/charge_macro with storage hymelhan:global.items.sword

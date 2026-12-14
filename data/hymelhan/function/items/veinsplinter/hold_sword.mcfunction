advancement revoke @s only hymelhan:items/veinsplinter/hold_sword

execute if score @s global.items.veinsplinter.poison_charges matches ..-1 run scoreboard players set @s global.items.veinsplinter.poison_charges 0

execute store result storage hymelhan:global.items.veinsplinter poison_charges int 1 run scoreboard players get @s global.items.veinsplinter.poison_charges
function hymelhan:items/veinsplinter/display_charge/charge_macro with storage hymelhan:global.items.veinsplinter

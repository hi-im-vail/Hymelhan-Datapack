advancement revoke @s only hymelhan:items/veinsplinter/gain_charge

execute unless score @s global.items.veinsplinter.poison_charges matches -1.. run scoreboard players set @s global.items.veinsplinter.poison_charges 0

execute unless score @s global.items.veinsplinter.poison_charges matches 7.. run playsound minecraft:block.end_portal_frame.fill ambient @a ~ ~ ~ 0.1 2
execute unless score @s global.items.veinsplinter.poison_charges matches 7.. run playsound minecraft:item.bottle.fill ambient @a ~ ~ ~ 0.5 2
execute unless score @s global.items.veinsplinter.poison_charges matches 7.. run particle dust{color:[0.878,0.341,0.282],scale:1} ~ ~1 ~ 0.3 0.5 0.3 1 50 normal
execute unless score @s global.items.veinsplinter.poison_charges matches 7.. run scoreboard players add @s global.items.veinsplinter.poison_charges 1
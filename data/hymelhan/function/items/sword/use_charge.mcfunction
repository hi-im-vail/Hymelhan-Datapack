advancement revoke @s only hymelhan:items/sword/use_charge

execute if score @s global.items.sword.poison_charges matches 1.. run playsound minecraft:entity.zombie_villager.cure ambient @a ~ ~ ~ 0.1 2
execute if score @s global.items.sword.poison_charges matches 1.. run playsound minecraft:entity.bee.sting ambient @a ~ ~ ~ 0.5 0.5
execute if score @s global.items.sword.poison_charges matches 1.. run particle dust{color:[0.702,0.192,0.114],scale:3} ~ ~1 ~ 0.4 0.8 0.4 1 50 normal
execute if score @s global.items.sword.poison_charges matches 1.. run scoreboard players remove @s global.items.sword.poison_charges 1

execute if score @s global.items.sword.poison_charges matches ..0 run function hymelhan:items/sword/deactivate

execute as @n[type=!player,nbt={HurtTime:10s},distance=..8] at @s run function hymelhan:items/sword/inflict_poison
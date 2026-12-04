summon marker ~ ~ ~ {Tags:["light_temple.beam_pos"]}


setblock ~ ~-1 ~ redstone_lamp[lit=true]

particle minecraft:wax_off ~ ~ ~ 0.5 0.5 0.5 1 20 force
particle minecraft:wax_on ~ ~ ~ 0.5 0.5 0.5 1 20 force

playsound minecraft:block.beacon.power_select ambient @a ~ ~ ~ 2 2
playsound minecraft:item.trident.return ambient @a ~ ~ ~ 1 0.5
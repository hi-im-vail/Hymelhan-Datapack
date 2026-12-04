tag @s add light_temple.particle_emit_enabled
playsound minecraft:block.beacon.power_select ambient @a ~ ~ ~ 0.75 1.5
particle minecraft:wax_off ~ ~ ~ 0.5 0.5 0.5 1 10 force
setblock ~ ~-1 ~ redstone_lamp[lit=true]
execute as @e[type=marker,tag=light_temple.particle_emit] at @s run setblock ~ ~-1 ~ redstone_lamp[lit=false]
execute as @e[type=marker,tag=light_temple.particle_emit] at @s run tag @s remove light_temple.particle_emit_enabled
execute as @e[type=marker,tag=light_temple.center_pos] at @s run setblock ~ ~-1 ~ redstone_lamp[lit=false]
scoreboard players reset #timer local.light_temple.anim_time
scoreboard players reset #timer local.light_temple.beam_time
kill @e[type=marker,tag=light_temple.beam_pos]
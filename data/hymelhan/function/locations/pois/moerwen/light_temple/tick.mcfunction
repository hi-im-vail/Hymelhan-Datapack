# every tick
scoreboard players add #timer local.light_temple.anim_time 1
execute if score #timer local.light_temple.anim_time matches 0..650 run scoreboard players add #timer local.light_temple.beam_time 1
execute if score #timer local.light_temple.anim_time matches 0..650 at @e[type=marker,tag=light_temple.particle_emit_enabled] facing entity @n[type=marker,tag=light_temple.center_pos] eyes run particle minecraft:end_rod ~ ~ ~ ^120000 ^ ^1000000 0.0000011 0 force


# BEAMS
execute if score #timer local.light_temple.beam_time matches 50.. as @e[type=marker,tag=light_temple.particle_emit,tag=!light_temple.particle_emit_enabled,limit=1,sort=random] at @s run function hymelhan:locations/pois/moerwen/light_temple/beam_enable
execute if score #timer local.light_temple.beam_time matches 50.. unless entity @e[tag=!light_temple.particle_emit_enabled] if score #timer local.light_temple.anim_time matches 750..
execute if score #timer local.light_temple.beam_time matches 50.. run scoreboard players reset #timer local.light_temple.beam_time


# effects
execute if score #timer local.light_temple.anim_time matches 300..500 run playsound minecraft:entity.guardian.attack ambient @a ~ ~ ~ 0.1 2
execute if score #timer local.light_temple.anim_time matches 500..850 run particle minecraft:white_smoke ~ ~ ~ 0.5 0.5 0.5 0.1 4
execute if score #timer local.light_temple.anim_time matches 500..850 run playsound minecraft:entity.guardian.attack ambient @a ~ ~ ~ 0.2 2

execute if score #timer local.light_temple.anim_time matches 650..750 as @e[type=marker,tag=light_temple.beam_pos] at @s run tp @s ~ ~0.5 ~
execute if score #timer local.light_temple.anim_time matches 650..750 facing ~ ~10 ~ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^10000000 0.00000015 0 force

execute if score #timer local.light_temple.anim_time matches 725..775 as @e[type=marker,tag=light_temple.beam_pos] at @s run tp @s ~ ~-1 ~
execute if score #timer local.light_temple.anim_time matches 725..775 as @e[type=marker,tag=light_temple.beam_pos] at @s run playsound minecraft:entity.firework_rocket.blast_far ambient @a ~ ~ ~ 0.5 2
execute if score #timer local.light_temple.anim_time matches 725..775 as @e[type=marker,tag=light_temple.beam_pos] at @s run particle dust{color:[1.000,0.906,0.290],scale:1} ~ ~ ~ 0.5 3 0.5 2 100 force

execute if score #timer local.light_temple.anim_time matches 775 as @e[type=marker,tag=light_temple.beam_pos] at @s run playsound minecraft:entity.generic.explode ambient @a ~ ~ ~ 1 0.5
execute if score #timer local.light_temple.anim_time matches 775..850 run particle dust{color:[1.000,0.906,0.290],scale:1} ~ ~ ~ 1 1 1 2 50 force
execute if score #timer local.light_temple.anim_time matches 775..850 run particle minecraft:explosion ~ ~ ~ 1 1 1 1 1 force
execute if score #timer local.light_temple.anim_time matches 775..850 run playsound minecraft:entity.generic.explode ambient @a ~ ~ ~ 0.1 1.5
execute if score #timer local.light_temple.anim_time matches 775..850 run function hymelhan:locations/pois/moerwen/light_temple/yellow_beams

execute if score #timer local.light_temple.anim_time matches 850 run particle minecraft:explosion_emitter ~ ~ ~ 1 1 1 1 1 force
execute if score #timer local.light_temple.anim_time matches 850 run playsound minecraft:entity.generic.explode ambient @a ~ ~ ~ 2 0.5
execute if score #timer local.light_temple.anim_time matches 850 run particle dust{color:[1.000,0.906,0.290],scale:3} ~ ~ ~ 1 1 1 2 50 force
execute if score #timer local.light_temple.anim_time matches 850 run summon lightning_bolt ~ ~ ~
execute if score #timer local.light_temple.anim_time matches 870 run summon item ~ ~1 ~ {Item:{id:"minecraft:command_block",count:1,components:{"minecraft:custom_name":'{"bold":true,"color":"light_purple","italic":false,"text":"Sunlit Charm","underlined":true}',"minecraft:lore":['"This charm holds a tempest"','"of swirling light deep"','"inside, making the bearer "','"feel stronger."','" "','{"color":"gray","italic":false,"text":"When in Off Hand:"}','{"color":"blue","italic":false,"text":" +25% Health"}','{"color":"blue","italic":false,"text":" -1 Attack Speed"}','" "','{"color":"light_purple","italic":false,"text":"Artifact","underlined":true}'],"minecraft:attribute_modifiers":{modifiers:[{id:"max_health",type:"max_health",amount:0.25,operation:"add_multiplied_total",slot:"offhand"},{id:"attack_speed",type:"attack_speed",amount:-1,operation:"add_value",slot:"offhand"}],show_in_tooltip:false},"minecraft:item_model":"sunlit_charm"}}}

execute if score #timer local.light_temple.anim_time matches 920 run tellraw @a[distance=..50] [{"bold":true,"color":"dark_red","italic":false,"text":"[ ??? ] "},{"bold":false,"color":"gray","italic":false,"text":"ERROR: Unable to retrieve system status, or harvest results. Initiating lockdown mode..."}]
execute if score #timer local.light_temple.anim_time matches 920 run playsound minecraft:block.note_block.bit ambient @a ~ ~ ~ 4 1

execute if score #timer local.light_temple.anim_time matches 980 as @e[type=marker,tag=light_temple.center_pos] at @s run setblock ~ ~-1 ~ redstone_lamp[lit=false]
execute if score #timer local.light_temple.anim_time matches 980 as @e[type=marker,tag=light_temple.particle_emit] at @s run setblock ~ ~-1 ~ redstone_lamp[lit=false]
execute if score #timer local.light_temple.anim_time matches 980 run playsound minecraft:block.beacon.deactivate ambient @a ~ ~ ~ 10 0.8

execute if score #timer local.light_temple.anim_time matches 1000 run tellraw @a[distance=..50] [{"bold":true,"color":"dark_red","italic":false,"text":"[ ??? ] "},{"bold":false,"color":"gray","italic":false,"text":"Facility lockdown successful. All systems will be rendered nonfunctional until a reboot signal is received from higher Verhônic command."}]
execute if score #timer local.light_temple.anim_time matches 1000 run playsound minecraft:block.note_block.bit ambient @a ~ ~ ~ 4 1

# functions
execute if score #timer local.light_temple.anim_time matches 0..1000 run schedule function hymelhan:locations/pois/moerwen/light_temple/loop 1
execute if score #timer local.light_temple.anim_time matches 650 as @n[type=marker,tag=light_temple.center_pos] at @s run function hymelhan:locations/pois/moerwen/light_temple/beam_down
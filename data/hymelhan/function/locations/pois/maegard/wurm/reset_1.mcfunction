# Lock off tree

fill 3279 64 1712 3279 65 1712 minecraft:flowering_azalea_leaves

# Remove quest based player tags

tag @e remove talked_to_archaeologist

# Reset blessed pollen

execute positioned 3281 63 1716 run kill @e[type=minecraft:item_frame,distance=..5,tag=blessed_pollen_item_frame]
summon item_frame 3281 63 1716 {NoGravity:0b,Silent:1b,CustomNameVisible:0b,Facing:1b,Invulnerable:0b,Invisible:1b,Tags:["blessed_pollen_item_frame"],Item:{id:"minecraft:honeycomb",count:1,components:{"minecraft:item_name":'{"color":"gray","text":"Blessed Pollen","underlined":true}',"minecraft:lore":['"Pollen of a plant hanging"','"onto life, blessed by the soul"','"of a long gone beast."','" "','{"color":"gray","italic":false,"text":"Trinket"}'],"minecraft:attribute_modifiers":{modifiers:[],show_in_tooltip:false}}}}

# Move entities

tp @n[tag=npc.therk.q1] 3554.5 30.5 1815.5 71.6 26.4
tp @n[tag=npc.therk.q2] 1416.48 14.3 1334.65
tp @n[tag=prop.scythe.therk] 3552.48 31.3 1811.65

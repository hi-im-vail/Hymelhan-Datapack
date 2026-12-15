# Store player coordinates

execute as @a store result score @s global.xcoord run data get entity @s Pos[0] 10
execute as @a store result score @s global.ycoord run data get entity @s Pos[1] 10
execute as @a store result score @s global.zcoord run data get entity @s Pos[2] 10

# Store player health

execute as @a store result score @s global.player.health run data get entity @s Health

# Settings trigger

execute as @a if score @s settings matches 1.. run function hymelhan:global/settings/trigger

# Store time of day

execute store result score #time global.daytime run time query daytime

# Dialogue interaction tracking

tp @n[tag=dia.therk.q1] @n[tag=npc.therk.q1]
tp @n[tag=dia.thessa.q1] @n[tag=npc.thessa.q1]

# revoke punch advancement
advancement revoke @s only hymelhan:global.interaction.punched


# run functions based on interaction tags

execute as @n[type=interaction,tag=global.enchantment_table.pos] at @s run function hymelhan:enchantments/enchanting/place_table/break_table
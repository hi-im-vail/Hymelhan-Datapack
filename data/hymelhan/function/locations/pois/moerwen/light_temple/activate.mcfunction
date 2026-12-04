tellraw @a[distance=..50] [{"bold":true,"color":"dark_red","italic":false,"text":"[ ??? ] "},{"bold":false,"color":"gray","italic":false,"text":"Activating harvesting sequence... Light itself will be harnessed shortly..."}]
playsound minecraft:block.note_block.bit ambient @a ~ ~ ~ 4 1
playsound minecraft:block.beacon.deactivate ambient @a ~ ~ ~ 2 2
function hymelhan:locations/pois/moerwen/light_temple/loop
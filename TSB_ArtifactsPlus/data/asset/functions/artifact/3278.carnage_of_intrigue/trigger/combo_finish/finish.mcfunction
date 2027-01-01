
# レーザーのやつ（語彙力）
    execute at @e[tag=3278.tp] run summon marker ~ ~ ~ {Tags:["3278.marker","3278.Marker.Teleport"]}

# 戻す
    # tp @e[tag=3278.tp,limit=1] @e[tag=3278.Point,limit=1]
    # data modify entity @e[tag=3238.tp,limit=1] Rotation set from entity @e[tag=3278.Point,limit=1] Rotation
    execute as @e[tag=3278.tp,limit=1] at @e[tag=3278.Point,limit=1] rotated as @e[tag=3278.Point,limit=1] run tp @s ~ ~ ~ ~ ~
    kill @e[tag=3278.Point]

# レーザー
    execute as @e[tag=3278.tp] at @s positioned ~ ~1.2 ~ facing entity @e[type=marker,tag=3278.Marker.Teleport,distance=..64,sort=nearest,limit=1] eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/laser/summon

# schejuleで追加攻撃
    schedule function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/schejule/finish 15t replace
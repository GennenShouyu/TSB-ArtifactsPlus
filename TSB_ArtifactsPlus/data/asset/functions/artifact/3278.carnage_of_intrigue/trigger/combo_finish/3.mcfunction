

# 自分をtp
    execute as @e[tag=3278.exec] at @s rotated ~ 0 run tp @e[tag=3278.tp,limit=1] ^ ^ ^-1 ~ 0

# 盲目付与
    effect give @e[tag=3278.tp] minecraft:blindness 2 1 true

# execを中心に次の実行者を決定
    execute as @e[type=#lib:living,type=!player,tag=!Uninterferable,tag=!3278.temporaly_exec,tag=!3278.exec,tag=!3278.target,distance=..30,limit=1,sort=furthest] run tag @s add 3278.temporaly_exec
# execをターゲットに設定
    tag @s add 3278.target
# 実行者タグの削除
    tag @s remove 3278.exec
# 次の実行者に実行者タグを付与
    tag @e[tag=3278.temporaly_exec] add 3278.exec
# 仮実行者タグを削除
    tag @e[tag=3278.temporaly_exec] remove 3278.temporaly_exec

# ダメージ
    execute anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/damage

# レーザー
    execute as @e[tag=3278.tp] at @s positioned ~ ~1.2 ~ facing entity @e[type=marker,tag=3278.Marker.Teleport,distance=..64,sort=nearest,limit=1] eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/laser/summon

# schejuleでループ
    schedule function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/schejule/ 8t replace


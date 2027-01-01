

# カウントリセット
    scoreboard players set #global 1BF.Count 0
# TP用タグ付与
    tag @s add 3278.tp
# エフェクトを付与
    data modify storage api: Argument.ID set value 4236
    function api:entity/mob/effect/give
    function api:entity/mob/effect/reset
# 戻す用のマーカー
    summon marker ~ ~ ~ {Tags:["3278.Point"]}
# 向きのコピー
    data modify entity @e[tag=3278.Point,limit=1] Rotation set from entity @s Rotation
# 実行者を指定するタグを付与
    execute as @e[type=#lib:living,type=!player,tag=!Uninterferable,tag=!3278.temporaly_exec,tag=!3278.target,sort=nearest,distance=..30,limit=1] run tag @s add 3278.exec
# カウント増加
    scoreboard players add #global 1BF.Count 1

# 次の実行者がいたら続行
    execute if entity @e[tag=3278.exec] as @e[tag=3278.exec] at @s run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/2

# 次の実行者がいなかったら終了処理
    execute unless entity @e[tag=3278.exec] run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/finish



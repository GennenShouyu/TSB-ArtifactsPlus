#> asset:object/3228.iron_meteor_cluster/tick/
#
# Objectのtick時の処理
#
# @within asset:object/alias/3228/tick

# Tick加算
    scoreboard players add @s General.Object.Tick 1

# 回転
    tp @s ~ ~ ~ ~20 ~-20

# 雪玉消滅か時間経過で爆発
    execute unless predicate lib:is_vehicle run function asset:object/3228.iron_meteor_cluster/tick/boom
    execute if score @s General.Object.Tick matches 60.. if entity @s run function asset:object/3228.iron_meteor_cluster/tick/boom

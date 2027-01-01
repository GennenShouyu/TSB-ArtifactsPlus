# damage
    execute as @e[tag=3278.target] at @s run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/schejule/damage

# tag 削除
    tag @e remove 3278.exec
    tag @e remove 3278.target
    tag @e remove 3278.tp

# 制御用の値にする（コンボ上限+1）
    scoreboard players set #global 1BF.Count 8

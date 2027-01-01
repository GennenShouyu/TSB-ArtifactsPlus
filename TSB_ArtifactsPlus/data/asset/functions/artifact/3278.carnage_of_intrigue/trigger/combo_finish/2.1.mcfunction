

# 実行者を中心に次のターゲットを決定
    execute as @e[tag=3278.exec] at @s run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/3

# 実行者がいなければ終了
    execute unless entity @e[tag=3278.exec] run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/finish
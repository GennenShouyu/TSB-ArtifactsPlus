

# カウント増加
    scoreboard players add #global 1BF.Count 1

# レーザーのやつ（語彙力）
    execute at @e[tag=3278.tp] run summon marker ~ ~ ~ {Tags:["3278.marker","3278.Marker.Teleport"]}


# カウントが上限でなければ続行
    execute if score #global 1BF.Count matches ..7 run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/2.1

# カウントが上限であれば終了
    execute unless score #global 1BF.Count matches ..7 run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/finish
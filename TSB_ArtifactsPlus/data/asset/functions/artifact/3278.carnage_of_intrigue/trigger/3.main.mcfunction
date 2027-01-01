#> asset:artifact/3278.carnage_of_intrigue/trigger/3.main
#
# 神器のメイン処理部
#
# @within function asset:artifact/3278.carnage_of_intrigue/trigger/2.check_condition

# 基本的な使用時の処理(MP消費や使用回数の処理など)を行う
    function asset:artifact/common/use/mainhand

# コンボカウントのリセット
    execute if score @s 1BF.Combo matches 4.. run scoreboard players reset @s 1BF.Combo
    execute unless score $TickSinceLastUse Temporary matches ..30 run scoreboard players reset @s 1BF.Combo

# コンボカウント加算
    scoreboard players add @s 1BF.Combo 1
# VFX
    execute if score @s 1BF.Combo matches 1 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/vfx/slash1
    execute if score @s 1BF.Combo matches 2 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/vfx/slash2
    execute if score @s 1BF.Combo matches 3 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/vfx/slash3
    execute if score @s 1BF.Combo matches 4 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/vfx/slash4

# ダメージ
    execute anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/damage

# コンボフィニッシュで投擲
    execute if score @s 1BF.Combo matches 4 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/summon_sword

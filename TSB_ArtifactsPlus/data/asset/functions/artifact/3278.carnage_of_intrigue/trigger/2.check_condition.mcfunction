#> asset:artifact/3278.carnage_of_intrigue/trigger/2.check_condition
#
# 神器の発動条件をチェックします
#
# @within function asset:artifact/3278.carnage_of_intrigue/trigger/1.trigger

# 神器の基本的な条件の確認を行うfunction、成功している場合CanUsedタグが付く
    function asset:artifact/common/check_condition/mainhand
# 他にアイテム等確認する場合はここに書く

# 前回の使用時のTickとの差を計算する
    execute store result score $LatestUseTick Temporary run data get storage asset:context Items.mainhand.tag.TSB.LatestUseTick
    execute store result score $TickSinceLastUse Temporary run time query gametime
    scoreboard players operation $TickSinceLastUse Temporary -= $LatestUseTick Temporary
    scoreboard players reset $LatestUseTick Temporary

# コンボフィニッシュを出したあとは、前回の使用時とのTickの差が13Tick以上でないと使用処理がキャンセルされる
    execute if score @s 1BF.Combo matches 4.. unless score $TickSinceLastUse Temporary matches 13.. run tag @s remove CanUsed

# 発動ロックエフェクトがついてるか確認
    execute if entity @s[tag=CanUsed] run data modify storage api: Argument.ID set value 4219
    execute if entity @s[tag=CanUsed] run function api:entity/mob/effect/get/from_id
# 付与されていたら大技禁止Tag付与
    execute if entity @s[tag=CanUsed] if data storage api: Return.Effect run tag @s add 3278.Ult

# しゃがみ時、敵がいなければ使用不可
    execute if predicate lib:is_sneaking as @e[type=#lib:living,tag=Enemy,distance=..30] run tag @s add 1BF.Victim
    execute if predicate lib:is_sneaking unless entity @e[type=#lib:living,tag=1BF.Victim,distance=..30] run tellraw @s [{"text": "攻撃対象がいません。","color":"red"}]
    execute if predicate lib:is_sneaking unless entity @e[type=#lib:living,tag=1BF.Victim,distance=..30] run tag @s remove CanUsed

# CanUsedタグをチェックして3.main.mcfunctionを実行する
    # しゃがみ
    execute if entity @s[tag=CanUsed,tag=!3278.Ult] if predicate lib:is_sneaking run function asset:artifact/3278.carnage_of_intrigue/trigger/combo_finish/1
    # 通常使用
    execute if entity @s[tag=CanUsed] unless predicate lib:is_sneaking run function asset:artifact/3278.carnage_of_intrigue/trigger/3.main

# リセット
    scoreboard players reset $TickSinceLastUse Temporary
    tag @a[tag=3278.Ult] remove 3278.Ult
    tag @a[tag=1BF.Victim] remove 1BF.Victim

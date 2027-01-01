#> asset:object/3226.carnage_of_intrigue/tick/
#
# Objectのtick時の処理
#
# @within asset:object/alias/3226/tick

# Tick加算
    scoreboard players add @s General.Object.Tick 1

    execute if score @s General.Object.Tick matches 10 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.5f,0f]}}

    execute if score @s General.Object.Tick matches 12 run playsound item.trident.hit_ground player @a ~ ~ ~ 1 1

# VFXとダメージ
    execute if score @s General.Object.Tick matches 17 positioned ~ ~2 ~ rotated ~ ~ run function asset:object/3226.carnage_of_intrigue/tick/vfx/slash1
    execute if score @s General.Object.Tick matches 17 run function asset:object/3226.carnage_of_intrigue/tick/damage

    execute if score @s General.Object.Tick matches 20 positioned ~ ~2 ~ rotated ~90 ~ run function asset:object/3226.carnage_of_intrigue/tick/vfx/slash2
    execute if score @s General.Object.Tick matches 20 run function asset:object/3226.carnage_of_intrigue/tick/damage

    execute if score @s General.Object.Tick matches 22 positioned ~ ~2 ~ rotated ~180 ~ run function asset:object/3226.carnage_of_intrigue/tick/vfx/slash3
    execute if score @s General.Object.Tick matches 22 run function asset:object/3226.carnage_of_intrigue/tick/damage

    execute if score @s General.Object.Tick matches 25 positioned ~ ~2 ~ rotated ~270 ~ run function asset:object/3226.carnage_of_intrigue/tick/vfx/slash4
    execute if score @s General.Object.Tick matches 25 run function asset:object/3226.carnage_of_intrigue/tick/damage

# 爆散
    execute if score @s General.Object.Tick matches 30 run particle minecraft:explosion ~ ~ ~ 1.5 1.5 1.5 0 5
    execute if score @s General.Object.Tick matches 30 run playsound minecraft:entity.generic.explode player @a ~ ~ ~ 1 0.7
    execute if score @s General.Object.Tick matches 30 run function asset:object/3226.carnage_of_intrigue/tick/damage
# 消す
    execute if score @s General.Object.Tick matches 30.. run kill @s
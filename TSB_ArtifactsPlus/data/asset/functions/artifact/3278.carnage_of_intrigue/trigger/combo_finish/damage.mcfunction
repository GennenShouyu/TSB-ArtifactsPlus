#> asset:artifact/3278.carnage_of_intrigue/trigger/damage
#
#
#
# @within function
#   asset:artifact/3278.carnage_of_intrigue/trigger/3.main
#   asset:artifact/3278.carnage_of_intrigue/trigger/rapid_slash

# VFX
    execute if score #global 1BF.Count matches 1 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/vfx/slash1
    execute if score #global 1BF.Count matches 2 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/vfx/slash2
    execute if score #global 1BF.Count matches 3 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/vfx/slash3
    execute if score #global 1BF.Count matches 4 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/vfx/slash4
    execute if score #global 1BF.Count matches 5 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/vfx/slash1
    execute if score #global 1BF.Count matches 6 anchored eyes run function asset:artifact/3278.carnage_of_intrigue/trigger/vfx/slash2

# タグ付与
    execute positioned ^ ^ ^1 run tag @e[type=#lib:living,type=!player,tag=!Uninterferable,distance=..3] add 1BF.Hit
    execute as @e[type=#lib:living,type=!player,tag=1BF.Hit,tag=!Uninterferable,distance=..3] positioned ^ ^ ^-100 run tag @s[type=#lib:living,type=!player,tag=1BF.Hit,tag=!Uninterferable,distance=..100] remove 1BF.Hit

# 引数の設定
    data modify storage api: Argument.Damage set value 333
    data modify storage api: Argument.AttackType set value "Physical"
    data modify storage api: Argument.ElementType set value "None"

# 補正functionを実行
    function api:damage/modifier

# ダメージ実行
    execute as @e[type=#lib:living,type=!player,tag=1BF.Hit,tag=!Uninterferable,distance=..16] run function api:damage/

# リセット
    function api:damage/reset

# ノクバ耐性を考慮して吹っ飛ばす
    data modify storage lib: Argument.VectorMagnitude set value -0.4
    data modify storage lib: Argument.KnockbackResist set value true
    execute as @e[type=#lib:living,type=!player,tag=1BF.Hit,tag=!Uninterferable,distance=..16] at @s facing entity @p[tag=this] feet rotated ~ ~5 run function lib:motion/
    data remove storage lib: Argument

# リセット
    tag @e[type=#lib:living,type=!player,tag=1BF.Hit,distance=..16] remove 1BF.Hit

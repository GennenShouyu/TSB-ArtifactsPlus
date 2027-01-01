# ダメージ
    data modify storage api: Argument.Damage set value 333
    data modify storage api: Argument.AttackType set value "Physical"
    data modify storage api: Argument.ElementType set value "None"
    function api:damage/modifier
    function api:damage/
    function api:damage/reset

# パーティクル
    execute at @s facing entity @s feet positioned ^ ^ ^0.5 run particle item redstone_block ~ ~1 ~ 0 1 0 0.15 50 force

# 音
    playsound minecraft:block.honey_block.break hostile @a[distance=..16] ~ ~ ~ 2 0.2
    playsound minecraft:block.slime_block.break hostile @a[distance=..16] ~ ~ ~ 1 0.2
    playsound minecraft:block.froglight.break hostile @a[distance=..16] ~ ~ ~ 2 0.2
    playsound ogg:block.pumpkin.carve2 hostile @a[distance=..16] ~ ~ ~ 2.0 0.2 1.0
    playsound ogg:block.nether_wood.break3 hostile @a[distance=..16] ~ ~ ~ 2.0 0.5 1.0

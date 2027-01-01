# 攻略度取得
    function api:global_vars/game_progress
    execute store result score $Progress Temporary run data get storage api: Return.Progress 100

# 攻略度75%以上で入手可能
    execute if score $Progress Temporary matches 75.. run function gs_artifactplus:trigger/1/main
# 攻略度不足
    execute unless score $Progress Temporary matches 75.. run tellraw @s {"text":"この神器の入手には攻略度が75%必要なようだ…","color":"red"}
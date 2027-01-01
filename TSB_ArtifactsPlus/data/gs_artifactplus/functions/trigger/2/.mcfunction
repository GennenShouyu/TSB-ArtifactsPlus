# trigger用スコアをリセット
    scoreboard players set @s TSBAP.trigger 0

# フラグが立っていればメッセージ
    execute if score #global TSBAP.limited_2 matches 1 run tellraw @s [{"text": "この神器は既に入手済みです。","color":"red"}]
# フラグが立っていなければ実行
    execute unless score #global TSBAP.limited_2 matches 1 run function gs_artifactplus:trigger/2/check_purification

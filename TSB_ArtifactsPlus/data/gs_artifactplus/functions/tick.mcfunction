#トリガーの有効化
    scoreboard players enable @a TSBAP.trigger

# trigger検知
    execute as @a[scores={TSBAP.trigger=1}] at @s run function gs_artifactplus:trigger/1/
    execute as @a[scores={TSBAP.trigger=2}] at @s run function gs_artifactplus:trigger/2/
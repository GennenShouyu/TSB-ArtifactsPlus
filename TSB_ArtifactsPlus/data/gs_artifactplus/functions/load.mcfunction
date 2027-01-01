# 各神器に必要なスコアボードを作成


    scoreboard objectives add TSBAP.message dummy
    scoreboard objectives add TSBAP.trigger trigger
    scoreboard objectives add TSBAP.limited_1 dummy
    scoreboard objectives add TSBAP.limited_2 dummy
    
    # メッセージ（一度のみ表示）
    execute unless score #global TSBAP.message matches 1 run schedule function gs_artifactplus:message 1s replace

    # 逆上の一斧 artifact/3219.axe_of_frenzy
    scoreboard objectives add 1A0.Charge dummy
    scoreboard objectives add 1A0.Count dummy

    # 虚ろを除く銃口 artifact/3224.void_bayonet
    scoreboard objectives add 1A1.Time dummy
    scoreboard objectives add 1A1.WaitingTime dummy
    scoreboard objectives add 1A1.Turn dummy

    # ワルキューレ・ミサイル artifact/3231.valkyrie_missile
    scoreboard objectives add 1A7.Tag dummy
    scoreboard objectives add 1A7.var dummy
    scoreboard objectives add 1A7.localvar dummy

    # シェイカー・ポテト artifact/3235.shaker_fries
    scoreboard objectives add 1A9.Charge dummy

    # ガンマンのリボルバー artifact/3238.gunslinger_s_revolver
    scoreboard objectives add 1B0.Charge dummy

    # リーパーズ・サイス artifact/3240.reapers_scythe
    scoreboard objectives add 1BD.Combo dummy
    scoreboard objectives add 1BD.LatestUseTick dummy

    # 諸刃の剣 artifact/3245.double_edged_sword
    scoreboard objectives add 1B9.Count dummy
    scoreboard objectives add 1B9.BonusRound dummy
    scoreboard objectives add nbs_artifact dummy
    scoreboard objectives add nbs_artifact_t dummy
    scoreboard players set speed nbs_artifact 85

    # トゥルースシーカー artifact/3250.truthseeker
    scoreboard objectives add 1B1.LatestUseTick dummy
    scoreboard objectives add 1B1.Combo dummy

    # タイタンの鎧 artifact/3256.titanium_helm
    scoreboard objectives add 1B7.Stack dummy

    # 悪魔の債権 artifact/3266.devil_s_debt
    scoreboard objectives add 1B3.Charge dummy
    scoreboard objectives add 1B3.Count dummy
    scoreboard players set @a 1B3.Count 0

    # ファイアボルトスロワー 3269.firebolt_thrower
    scoreboard objectives add 1B4.ChainCount dummy

    # 氷の牙 artifact/3270.fang_of_frost
    scoreboard objectives add 1B6.Charge dummy
    scoreboard objectives add 1B6.Count dummy

    # 蚊取閃光 object/3201.anti_mosquito_flash
    scoreboard objectives add 3201.Shot dummy

    # エナジー・スター object/3214.energy_star
    scoreboard objectives add 3214.hit dummy

    # チルゲイルナイフ artifact/3267.chill_gale_knife
    scoreboard objectives add 1BC.Stack dummy

    # プラズマティック・ソード artifact/3273.plasmatic_sword
    scoreboard objectives add 1BB.Combo dummy

    # トリガー artifact/3276.minigun_turret_trigger
    scoreboard objectives add 1BE.TurretDismount deathCount

    # 謀剣「カルネージ」 artifact/3278.carnage_of_intrigue
    scoreboard objectives add 1BF.Combo dummy
    scoreboard objectives add 1BF.Count dummy
    scoreboard players set #global 1BF.Count 8
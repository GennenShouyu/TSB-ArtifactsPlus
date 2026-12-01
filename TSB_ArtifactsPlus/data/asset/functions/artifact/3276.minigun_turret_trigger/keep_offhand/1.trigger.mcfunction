#> asset:artifact/3276.minigun_turret_trigger/keep_offhand/1.trigger
#
# 指定したイベントタイミングで実行されるfunction
#
# @within tag/function asset:artifact/**

# storage asset:idのoffhandに装備している神器のIDが入っているので比較し、~/2.check_condition.mcfunctionを実行する
    execute if data storage asset:context id{offhand:3276} run function asset:artifact/3276.minigun_turret_trigger/keep_offhand/2.check_condition
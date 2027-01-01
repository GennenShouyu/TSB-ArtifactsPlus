#> asset:object/3227.iron_meteor/init/
#
# Objectのinit時の処理
#
# @within asset:object/alias/3227/init

# Motion
    data modify storage lib: Argument.VectorMagnitude set from storage asset:context this.Motion
    execute on vehicle run function lib:motion/

# 描画更新
    execute on vehicle run damage @s 1

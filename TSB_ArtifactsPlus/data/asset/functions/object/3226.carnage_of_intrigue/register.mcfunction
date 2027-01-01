#> asset:object/3226.carnage_of_intrigue/register
#
# Objectのデータを指定
#
# @within function asset:object/alias/3226/register

# 継承(オプション)
    # data modify storage asset:object Extends append value 
    # function asset:object/extends
# 他のObjectに継承されることを許可するか (boolean) (オプション)
    # data modify storage asset:object ExtendsSafe set value 
# 継承されることを前提とした、抽象的なObjectであるかどうか(boolean)
    data modify storage asset:object IsAbstract set value false
# Tickするかどうか(boolean) (オプション)
    # data modify storage asset:object IsTicking set value 

# ID (int)
    data modify storage asset:object ID set value 3226
# 設定しないとエラーが出るので速度と飛距離設定
    data modify storage asset:object Field.Speed set value 0
    data modify storage asset:object Field.Range set value 0
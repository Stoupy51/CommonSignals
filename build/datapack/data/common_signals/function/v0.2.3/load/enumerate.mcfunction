
#> common_signals:v0.2.3/load/enumerate
#
# @within	#common_signals:enumerate
#

# If current major is too low, take this whole version, so an older version's minor and patch do not stay
execute unless score #common_signals.major load.status matches 0.. run scoreboard players set #common_signals.patch load.status 3
execute unless score #common_signals.major load.status matches 0.. run scoreboard players set #common_signals.minor load.status 2
execute unless score #common_signals.major load.status matches 0.. run scoreboard players set #common_signals.major load.status 0

# If current minor is too low, take this minor and its patch (only if major is correct)
execute if score #common_signals.major load.status matches 0 unless score #common_signals.minor load.status matches 2.. run scoreboard players set #common_signals.patch load.status 3
execute if score #common_signals.major load.status matches 0 unless score #common_signals.minor load.status matches 2.. run scoreboard players set #common_signals.minor load.status 2

# If current patch is too low, set it to the current patch (only if major and minor are correct)
execute if score #common_signals.major load.status matches 0 if score #common_signals.minor load.status matches 2 unless score #common_signals.patch load.status matches 3.. run scoreboard players set #common_signals.patch load.status 3


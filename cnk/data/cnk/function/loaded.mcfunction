tellraw @a[gamemode=creative] [{"translate":"cnk.tooltip","font":"cnk:tooltip","color":"white","italic":false},{text:" ","font":"minecraft:default"},{"translate":cnk.loaded,"font":"minecraft:default"}]

scoreboard objectives add cnk.distance dummy
scoreboard objectives add cnk.reach dummy
scoreboard objectives add cnk.age dummy
scoreboard objectives add cnk.dummy dummy
scoreboard objectives add cnk.max_age dummy

scoreboard objectives add cnk.break_short_grass minecraft.mined:short_grass
scoreboard objectives add cnk.break_tall_grass minecraft.mined:tall_grass

scoreboard objectives add cnk.cooking_pot_item_count dummy
scoreboard objectives add cnk.cook_time dummy
scoreboard objectives add cnk.cook_cooldown dummy

scoreboard objectives add cnk.hit_count dummy
scoreboard objectives add cnk.hit_timer dummy

scoreboard objectives add cnk.item_count dummy
scoreboard objectives add cnk.mix_time dummy
scoreboard objectives add cnk.rotation dummy

scoreboard objectives add cnk.uid dummy

scoreboard objectives add cnk.brew_time dummy

scoreboard objectives add cnk.timer dummy
scoreboard objectives add cnk.hurt_timer dummy
scoreboard objectives add cnk.spin_timer dummy

scoreboard objectives add cnk.fizz_timer dummy

scoreboard objectives add cnk.scythe_cooldown dummy

scoreboard objectives add cnk.level dummy

scoreboard objectives add cnk.distill_timer dummy
scoreboard objectives add cnk.distill_goal dummy

scoreboard objectives add cnk.wine_time_cooldown dummy

scoreboard objectives add cnk.wine_time dummy

scoreboard objectives add cnk.drop_food minecraft.dropped:minecraft.poisonous_potato

scoreboard objectives add cnk.speak_cooldown dummy

scoreboard objectives add cnk.use_book minecraft.used:minecraft.written_book

scoreboard objectives add cnk.use_lectern minecraft.custom:minecraft.interact_with_lectern

scoreboard objectives add cnk.cookbook_buttons trigger

scoreboard objectives add cnk.cookbook_current_page dummy
scoreboard objectives add cnk.cookbook_previous_page dummy

scoreboard objectives add cnk.previous_incomplete_recipe dummy
scoreboard objectives add cnk.next_incomplete_recipe dummy

scoreboard objectives add cnk.distiller_book_buttons trigger

scoreboard objectives add cnk.distiller_book_current_page dummy

scoreboard objectives add cnk.settings trigger

scoreboard objectives add cnk.foodie_book_buttons trigger

scoreboard objectives add cnk.seed_cooldown dummy

scoreboard objectives add cnk.bottle_count dummy

scoreboard objectives add cnk.crop_version dummy
scoreboard objectives add cnk.block_version dummy

scoreboard objectives add cnk.candy_count dummy

scoreboard objectives add cnk.treat_basket_timer dummy

scoreboard objectives add cnk.use_cooldown dummy

scoreboard objectives add cnk.max_quantity dummy

scoreboard objectives add cnk.lectern_x dummy
scoreboard objectives add cnk.lectern_y dummy
scoreboard objectives add cnk.lectern_z dummy

scoreboard objectives add cnk.damage_taken minecraft.custom:minecraft.damage_taken
scoreboard objectives add cnk.feast_time dummy

scoreboard objectives add cnk.trade_reset_time dummy

scoreboard objectives add cnk.food food

scoreboard objectives add cnk.bites dummy

scoreboard objectives add cnk.confetti_cannon_timer dummy

# statistics
scoreboard objectives add cnk.statistic.food_cooked dummy
scoreboard objectives add cnk.statistic.food_mixed dummy
scoreboard objectives add cnk.statistic.food_cut dummy
scoreboard objectives add cnk.statistic.drinks_bottled dummy
scoreboard objectives add cnk.statistic.crops_harvested dummy
scoreboard objectives add cnk.statistic.parcels_opened dummy
scoreboard objectives add cnk.statistic.sprites_used dummy
scoreboard objectives add cnk.statistic.oldest_wine_drank dummy
scoreboard objectives add cnk.statistic.feasts_eaten dummy
scoreboard objectives add cnk.statistic.bosses_defeated dummy

scoreboard players set $installed cnk.dummy 1

# set 16 days in a year by default
execute unless data storage cnk:admin settings.days_in_a_year run data modify storage cnk:admin settings.days_in_a_year set value 16

# set fizz trade reset time to 3 days by default
execute unless score $trade_reset_time cnk.dummy matches 1.. run scoreboard players set $trade_reset_time cnk.dummy 3

# setup yellow shulker box
function cnk:yellow_shulker_box

// Only initialize once
if (!variable_global_exists("enemy_heart_count")) {
    global.enemy_heart_count = 3; // starting hearts
} else {
    global.enemy_heart_count += 1; // increase hearts on reload
}

hearts = global.enemy_heart_count;
heart_width = sprite_get_width(spr_boss_full);
heart_spacing = 4;
game_over = false;

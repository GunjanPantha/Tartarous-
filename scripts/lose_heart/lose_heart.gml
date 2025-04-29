function lose_heart() {
    if (hearts > 0) {
        hearts -= 1;
    }
    
    if (hearts <= 0 && !game_over) {
        game_over = true;

        // Safely destroy player, boss, and enemy heart
        if (instance_exists(obj_player1)) {
            instance_destroy(obj_player1);
        }
        if (instance_exists(obj_boss)) {
            instance_destroy(obj_boss);
        }
        if (instance_exists(obj_enemy_heart)) {
            instance_destroy(obj_enemy_heart);
        }
    }
}

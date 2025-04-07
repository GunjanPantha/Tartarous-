hearts = 3; // starts with 3 hearts
heart_width = sprite_get_width(spr_heart_full); // width of a heart sprite
heart_spacing = 4; // spacing between hearts
game_over = false; // initialize game over state

function lose_heart() {
    if (hearts > 0) {
        hearts -= 1;
    }
    
    //check if hearts have reached zero
    if (hearts <= 0) {
        //trigger game over
        game_over = true;
        
        //delete obj_player1 and obj_boss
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
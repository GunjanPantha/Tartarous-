/// obj_slash → Collision → obj_boss

// Damage per slash
var dmg = 1;

// Find the one instance of your heart‐tracker
var heart_inst = instance_find(obj_enemy_heart, 0);
if (heart_inst != noone) {
    with (heart_inst) {
        hearts -= dmg;
        
        // Optional: if you want the boss to disappear too
        if (hearts <= 0) {
            // game over for boss
            game_over = true;
            instance_destroy(obj_boss);
        }
    }
}

// Destroy this slash so it only hits once
instance_destroy();

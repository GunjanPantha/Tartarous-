if (other.vulnerable) {
    // damage per slash
    var dmg = 1;

    // find the one instance of your heart‐tracker
    var heart_inst = instance_find(obj_enemy_heart, 0);
    if (heart_inst != noone) {
        with (heart_inst) {
            hearts -= dmg;
            audio_play_sound(snd_bosshurt, 1, false);

            if (hearts <= 0) {
                game_over = true;
                instance_destroy(obj_boss);
            }
        }
    }
}

// destroy this slash so it only hits once
instance_destroy();

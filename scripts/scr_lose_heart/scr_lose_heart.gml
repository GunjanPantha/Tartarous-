/// @function scr_lose_heart(target)
/// @param target - instance of obj_heart_system

var target = argument0;

if (instance_exists(target)) {
    if (target.hearts > 0) {
        target.hearts -= 1;
    }

    if (target.hearts <= 0 && !target.game_over) {
        target.game_over = true;

        if (instance_exists(obj_player1)) instance_destroy(obj_player1);
        if (instance_exists(obj_boss)) instance_destroy(obj_boss);
		if (instance_exists(obj_hp_drop)) instance_destroy(obj_hp_drop);
        if (instance_exists(obj_enemy_heart)) instance_destroy(obj_enemy_heart);
    }
}

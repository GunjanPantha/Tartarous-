if (variable_global_exists("boss_dead") && global.boss_dead) {
    active = true;
} else {
    active = false;
}

if (instance_exists(obj_boss)) {
    visible = false;
    mask_index = -1;
} else {
    visible = true;
    mask_index = sprite_index;
}

if (popup_timer > 0) {
    popup_timer--;
}


if (variable_global_exists("boss_dead") && global.boss_dead) {
    active = true;
} else {
    active = false;
}

if (popup_timer > 0) {
    popup_timer--;
}

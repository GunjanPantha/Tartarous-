// Follow the boss's position
if (instance_exists(boss)) {
    x = boss.x - sprite_get_xoffset(boss.sprite_index) + (boss.sprite_width / 2);
    y = boss.y - sprite_get_yoffset(boss.sprite_index) + (boss.sprite_height / 2);

    // Check if boss is attacking or vulnerable
    if (boss.attacking || boss.vulnerable) {
        visible = false; // Hide shield
    } else {
        visible = true; // Show shield
    }
}
else {
    instance_destroy(); // If boss is gone, destroy shield
}

if (!attacking && !vulnerable) {
    switch (direction_facing) {
        case "down":
            sprite_index = spr_boss_down;
            break;
        case "up":
            sprite_index = spr_boss_up;
            break;
        case "left":
            sprite_index = spr_boss_left;
            break;
        case "right":
            sprite_index = spr_boss_right;
            break;
    }
}
draw_self();
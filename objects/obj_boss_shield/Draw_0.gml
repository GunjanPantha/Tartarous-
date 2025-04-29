if (instance_exists(boss)) {
    if (visible) {
        draw_set_alpha(0.5);
        draw_set_color(c_blue);
        draw_circle(x, y, max(boss.sprite_width, boss.sprite_height) / 2 + 5, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}
else {
    instance_destroy();
}

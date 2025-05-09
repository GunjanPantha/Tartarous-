if (instance_exists(boss)) {
    if (visible) {
        draw_set_alpha(0.5);
        draw_set_color(c_blue);
        draw_circle(x, y, shield_radius, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}
else {
    instance_destroy();
}

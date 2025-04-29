if (!game_over) {
    // Draw hearts
    var xx = room_width - heart_width;
    var yy = 0;
    
    for (var i = 0; i < hearts; i++) {
        draw_sprite(spr_heart_full, 0, xx, yy);
        xx -= heart_width + heart_spacing;
    }
}
else {
    // Draw game over screen
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false); // Black background

    draw_set_color(c_white);
    draw_text(room_width / 2, room_height / 2, "Game Over\n(Press Enter to Restart)");
}

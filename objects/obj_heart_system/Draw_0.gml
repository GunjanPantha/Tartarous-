	if (!game_over) {
    //draw hearts
    var xx = room_width - heart_width;
    var yy = 0;
    for (var i = 0; i < hearts; i += 1) {
        draw_sprite(spr_heart_full, 0, xx, yy);
        xx -= heart_width + heart_spacing;
    }
} else {
    //draw game over screen
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false); // Draw black background
    draw_set_color(c_white);
    draw_text(room_width / 2, room_height / 2, "Game Over \n (Press enter to play again)");
    
    //restart game
    if (keyboard_check_pressed(vk_enter)) {
        game_restart(); 
    }
}

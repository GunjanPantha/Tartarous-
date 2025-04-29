if (global.boss_dead) {
	room_goto(targetRoom);
	obj_player1.x = targetX;
	obj_player1.y = targetY;
	
}else if (!global.boss_dead){
	draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false); // Draw black background
    draw_set_color(c_white);
    draw_text(room_width / 2, room_height / 2, "Game Over \n (Press enter to play again)");
}




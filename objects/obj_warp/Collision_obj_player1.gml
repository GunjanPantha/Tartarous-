if (global.boss_dead) {
	room_goto(targetRoom);
	obj_player1.x = targetX;
	obj_player1.y = targetY;
	
}else if (!global.boss_dead){
	show_message("You must defeat the boss first!");
}




if (instance_exists(obj_player1) && distance_to_object(obj_player1) < distance_to_object(obj_player1))
{
	target_x = obj_player1.x;
	target_y = obj_player1.y; // Fixed the typo here
}
else
{
	target_x = random_range(xstart - 100, xstart + 100);
	target_y = random_range(ystart - 100, ystart + 100);
}

alarm[0] = 60;
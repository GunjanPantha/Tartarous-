xspd = 0;
yspd = 0;

move_spd = 1;

sprite[RIGHT] = spr_player_right;
sprite[UP] = spr_player_up;
sprite[LEFT] = spr_player_left;
sprite[DOWN] = spr_player_down;

face = DOWN;

is_attacking = false;
attack_timer = 0;
attack_duration = room_speed / 6; // ~10 fps x 3 frames = 18 steps

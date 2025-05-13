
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
attack_duration = room_speed / 6; 

invincible = false; // Is player invincible?
invincible_timer = 0; // Timer for how long invincible
invincible_duration = 60; // 60 frames = 1 second at 60fps

if (room == Room3) {
    x = 210;
    y = 260;
}


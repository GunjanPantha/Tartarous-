right_key = keyboard_check(vk_right);
up_key = keyboard_check(vk_up);
left_key = keyboard_check(vk_left);
down_key = keyboard_check(vk_down);
var boss = instance_find(obj_Boss, 0);

//attack
if (!is_attacking && keyboard_check_pressed(vk_space)) {
    is_attacking = true;
    attack_timer = attack_duration;

    //slash position
    var slash_x = x;
    var slash_y = y;
    var slash_sprite;

    switch (face) {
    case UP:
        slash_sprite = spr_slash_up;
        slash_x = x;
        slash_y = y - 15 - 10; //half player height + half slash height
        break;

    case DOWN:
        slash_sprite = spr_slash_down;
        slash_x = x;
        slash_y = y + 15 + 10;
        break;

    case LEFT:
        slash_sprite = spr_slash_left;
        slash_x = x - 10 - 12; //half player width + half slash width
        slash_y = y;
        break;

    case RIGHT:
        slash_sprite = spr_slash_right;
        slash_x = x + 10 + 12;
        slash_y = y;
        break;
}


    var slash = instance_create_layer(slash_x, slash_y, layer, obj_slash);
    slash.sprite_index = slash_sprite;
}

//while attacking: countdown
if (is_attacking) {
    attack_timer--;
    if (attack_timer <= 0) {
        is_attacking = false;
    }

    //no movement during attack
    xspd = 0;
    yspd = 0;
} else {
    //get speed from keys
    xspd = (right_key - left_key) * move_spd;
    yspd = (down_key - up_key) * move_spd;

    
    mask_index = sprite[DOWN];

    if (yspd == 0) {
        if (xspd > 0) face = RIGHT;
        if (xspd < 0) face = LEFT;
    }

    if (xspd == 0) {
        if (yspd > 0) face = DOWN;
        if (yspd < 0) face = UP;
    }

    if (xspd > 0 && face == LEFT) face = RIGHT;
    if (xspd < 0 && face == RIGHT) face = LEFT;
    if (yspd > 0 && face == UP) face = DOWN;
    if (yspd < 0 && face == DOWN) face = UP;
}

//apply sprite
sprite_index = sprite[face];

//collisions
if (place_meeting(x + xspd, y, obj_wall)) xspd = 0;
if (place_meeting(x, y + yspd, obj_wall)) yspd = 0;

//move
x += xspd;
y += yspd;

//animate
if (xspd == 0 && yspd == 0 && !is_attacking) {
    image_index = 0;
}

if (boss != noone && boss.health <= 0) {
	if (up_key) {
		x = obj_warp.dest_x;
		y = obj_warp.dest_y;
	}
}



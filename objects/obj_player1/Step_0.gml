// Input
right_key = keyboard_check(vk_right);
up_key = keyboard_check(vk_up);
left_key = keyboard_check(vk_left);
down_key = keyboard_check(vk_down);

// Attack
if (!is_attacking && keyboard_check_pressed(vk_space)) {
    is_attacking = true;
    attack_timer = attack_duration;

    // Slash position
    var slash_x = x;
    var slash_y = y;
    var slash_sprite;

    switch (face) {
    case UP:
        slash_sprite = spr_slash_up;
        slash_x = x;
        slash_y = y - 15 - 10; // Half player height + half slash height
        break;

    case DOWN:
        slash_sprite = spr_slash_down;
        slash_x = x;
        slash_y = y + 15 + 10;
        break;

    case LEFT:
        slash_sprite = spr_slash_left;
        slash_x = x - 10 - 12; // Half player width + half slash width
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

// While attacking: countdown
if (is_attacking) {
    attack_timer--;
    if (attack_timer <= 0) {
        is_attacking = false;
    }

    // No movement during attack
    xspd = 0;
    yspd = 0;
} else {
    // Get speed from keys
    xspd = (right_key - left_key) * move_spd;
    yspd = (down_key - up_key) * move_spd;

if (xspd != 0 && yspd != 0) {
    xspd *= 0.7071;
    yspd *= 0.7071;
}
    // Direction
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

// Apply sprite
sprite_index = sprite[face];

// Collisions
if (place_meeting(x + xspd, y, obj_wall)) xspd = 0;
if (place_meeting(x, y + yspd, obj_wall)) yspd = 0;

// Move
x += xspd;
y += yspd;

// Animate
if (xspd == 0 && yspd == 0 && !is_attacking) {
    image_index = 0;
}

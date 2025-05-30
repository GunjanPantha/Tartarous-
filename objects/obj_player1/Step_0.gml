// 1. Handle input keys
var right_key = keyboard_check(vk_right);
var up_key = keyboard_check(vk_up);
var left_key = keyboard_check(vk_left);
var down_key = keyboard_check(vk_down);

// 2. Handle attacking
if (!is_attacking && keyboard_check_pressed(vk_space)) {
    is_attacking = true;
	audio_play_sound(snd_swing, 1, false); 
    attack_timer = attack_duration;

    var slash_x = x;
    var slash_y = y;
    var slash_sprite;

    switch (face) {
        case UP:
            slash_sprite = spr_slash_up;
            slash_x = x;
            slash_y = y - 25;
            break;
        case DOWN:
            slash_sprite = spr_slash_down;
            slash_x = x;
            slash_y = y + 25;
            break;
        case LEFT:
            slash_sprite = spr_slash_left;
            slash_x = x - 22;
            slash_y = y;
            break;
        case RIGHT:
            slash_sprite = spr_slash_right;
            slash_x = x + 22;
            slash_y = y;
            break;
    }

    var slash = instance_create_layer(slash_x, slash_y, layer, obj_slash);
    slash.sprite_index = slash_sprite;
}

// 3. Attack timing and movement lock
if (is_attacking) {
    attack_timer--;
    if (attack_timer <= 0) {
        is_attacking = false;
    }

    xspd = 0;
    yspd = 0;
}
else {
    // 4. Calculate normal move speed
    xspd = (right_key - left_key) * move_spd;
    yspd = (down_key - up_key) * move_spd;

    // 5. Update facing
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

// 6. Predict future position
var future_x = x + xspd;
var future_y = y + yspd;

// 7. Check wall collisions
if (place_meeting(future_x, y, obj_wall)) {
    xspd = 0;
    future_x = x; // Cancel future movement
}
if (place_meeting(x, future_y, obj_wall)) {
    yspd = 0;
    future_y = y;
}

// 8. Check shield collisions (Before moving)
if (instance_exists(obj_boss_shield)) {
    var shield = obj_boss_shield;
    if (shield.visible) {
        var dist_to_shield = point_distance(future_x, future_y, shield.x, shield.y);
        if (dist_to_shield < shield.shield_radius) {

            // Only damage if not invincible
            if (!invincible) {
                var heart_system = instance_find(obj_heart_system, 0);
                if (instance_exists(heart_system)) {
                    scr_lose_heart(heart_system);
                }
                invincible = true;
                invincible_timer = 0;
            }

            // Push player 20 pixels OUTSIDE from shield
            var push_dir = point_direction(shield.x, shield.y, x, y);
            x = shield.x + lengthdir_x(shield.shield_radius + 20, push_dir);
            y = shield.y + lengthdir_y(shield.shield_radius + 20, push_dir);

            // Cancel movement for this frame
            xspd = 0;
            yspd = 0;
            future_x = x;
            future_y = y;
        }
    }
}

// 9. Now move
x += xspd;
y += yspd;

// 10. Handle invincibility timer
if (invincible) {
    invincible_timer++;
    if (invincible_timer >= invincible_duration) {
        invincible = false;
        invincible_timer = 0;
    }
}

// 11. Update sprite and animation
sprite_index = sprite[face];
if (xspd == 0 && yspd == 0 && !is_attacking) {
    image_index = 0;
}

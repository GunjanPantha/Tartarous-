if (instance_exists(obj_player1)) {
    var player_x = obj_player1.x;
    var player_y = obj_player1.y;
    var distance_to_player = point_distance(x, y, player_x, player_y);

    // Touch-triggered attack
    if (place_meeting(x, y, obj_player1) && !attacking && !vulnerable) {
        attacking = true;
        sprite_index = spr_boss_attacking;
        speed = 0;
        attack_timer = 0;

        if (distance_to_player <= 30) {
            obj_heart_system.lose_heart();
        }
    }

    if (attacking) {
        attack_timer++;
        if (attack_timer >= attack_duration) {
            attacking = false;
            vulnerable = true;
            vun_timer = 0;
            vun_duration = irandom_range(120, 300); // 2–5 sec
        }
    }
    else if (vulnerable) {
        sprite_index = spr_boss_vun;
        vun_timer++;

        if (vun_timer >= vun_duration) {
            vulnerable = false;
            attack_cooldown_timer = 0;
            next_attack_time = irandom_range(120, 480); // 2–8 sec
            speed = base_speed; // Resume movement
        }
    }
    else {
        // Always chase if not attacking or vulnerable
        move_towards_point(player_x, player_y, base_speed);

        // Direction facing
        var angle = point_direction(x, y, player_x, player_y);
        if (angle >= 45 && angle < 135) {
            direction_facing = "up";
        } else if (angle >= 135 && angle < 225) {
            direction_facing = "left";
        } else if (angle >= 225 && angle < 315) {
            direction_facing = "down";
        } else {
            direction_facing = "right";
        }

        // Random attack trigger
        attack_cooldown_timer++;
        if (attack_cooldown_timer >= next_attack_time) {
            attacking = true;
            sprite_index = spr_boss_attacking;
            speed = 0;
            attack_timer = 0;

            if (distance_to_player <= 30) {
                obj_heart_system.lose_heart();
            }
        }

        // Fallback: attack if within range
        if (distance_to_player <= attack_range) {
            attacking = true;
            sprite_index = spr_boss_attacking;
            speed = 0;
            attack_timer = 0;

            if (distance_to_player <= 30) {
                obj_heart_system.lose_heart();
            }
        }
    }
} else {
    speed = 0;
}

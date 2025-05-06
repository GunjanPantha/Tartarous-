// STEP EVENT: obj_boss

if (instance_exists(obj_player1)) {
    var player_x = obj_player1.x;
    var player_y = obj_player1.y;
    var distance_to_player = point_distance(x, y, player_x, player_y);

    if (attacking) {
        attack_timer++;
        if (attack_timer >= attack_duration) {
            attacking = false;
            vulnerable = true;
            vun_timer = 0;
            vun_duration = irandom_range(120, 300);
        }
    }
    else if (vulnerable) {
        sprite_index = spr_boss_vun;
        vun_timer++;

        if (vun_timer >= vun_duration) {
            vulnerable = false;
            attack_cooldown_timer = 0;
            next_attack_time = irandom_range(120, 480);
            speed = base_speed;

            // Recreate the shield if destroyed
            if (!instance_exists(obj_boss_shield)) {
                shield = instance_create_layer(x, y, layer, obj_boss_shield);
                shield.boss = id;
                shield.shield_radius = shield_radius;
            }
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
            sprite_index = spr_boss_attack_right;
            speed = 0;
            attack_timer = 0;

            if (distance_to_player <= attack_range) {
                var heart_system = instance_find(obj_heart_system, 0);
                if (instance_exists(heart_system)) {
                    scr_lose_heart(heart_system);
                }
            }
        }
    }
} else {
    speed = 0;
}

if (instance_exists(obj_player1)) {
    var player_x = obj_player1.x;
    var player_y = obj_player1.y;
    var distance_to_player = point_distance(x, y, player_x, player_y);

    if (attacking) {
        attack_timer++;
        if (attack_timer >= attack_duration) {
            attacking = false;
            vulnerable = true;
            attack_timer = 0;
        }
    } else if (vulnerable) {
        vun_timer++;
        sprite_index = spr_boss_vun;
        if (vun_timer >= vun_duration) {
            vulnerable = false;
            vun_timer = 0;
            speed = 0.5; // Resume movement
        }
    } else {
        if (distance_to_player <= attack_range) {
            // Stop moving before attacking
            speed = 0;
            move_timer = 0;
            attacking = true;
            sprite_index = spr_boss_attacking;
            obj_heart_system.lose_heart(); // Damage the player
  
  
 
 
 
  
  
  
  
  
      } else {
            // Only move if NOT attacking
            move_timer++;
            if (move_timer >= move_interval) {
                move_timer = 0;
            } else {
                move_towards_point(player_x, player_y, speed);
                
                // Smooth facing direction calculation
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
            }
        }
    }
} else {
    speed = 0;
}

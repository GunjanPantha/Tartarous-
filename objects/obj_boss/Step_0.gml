
if (instance_exists(obj_player1)) {
    //get the player's position
    var player_x = obj_player1.x;
    var player_y = obj_player1.y;
    
    //start moving
    move_towards_point(player_x, player_y, speed);
    
    //determine direction based on the player
    var angle = point_direction(x, y, player_x, player_y);
    
    //set direction and sprite based on angle
    if (angle >= 45 && angle < 135) {
        direction_facing = "up";
    } else if (angle >= 135 && angle < 225) {
        direction_facing = "left";
    } else if (angle >= 225 && angle < 315) {
        direction_facing = "down";
    } else {
        direction_facing = "right";
    }
} else {
    speed = 0; 
}
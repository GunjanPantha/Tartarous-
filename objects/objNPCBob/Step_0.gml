// update timer
move_timer -= 0.5;

if (move_timer <= 0) {
    is_moving = !is_moving; // toggle idle/move
    move_timer = irandom_range(30, 60); // reset timer

    if (is_moving) {
        move_dir = choose(0, 90, 180, 270); // pick new direction
    }
}

if (is_moving) {
    var dx = 0;
    var dy = 0;

    // convert direction into x/y movement
    switch (move_dir) {
        case 0:    dx = speed; break;     // right
        case 90:   dy = -speed; break;    // up
        case 180:  dx = -speed; break;    // left
        case 270:  dy = speed; break;     // down
    }

    // collision check with walls BEFORE moving
    if (!place_meeting(x + dx, y + dy, obj_wall)) {
        x += dx;
        y += dy;
    } else {
        // if hit wall, stop moving
        is_moving = false;
        move_timer = irandom_range(30, 60);
    }
}


if (instance_exists(obj_player1)) {
    var dist = point_distance(x, y, obj_player1.x, obj_player1.y);

    if (dist < interaction_range) {
        can_interact = true;

        // Check for key press (E or Space)
        if (keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_space)) {
            show_message("Hello, traveler! Need something?");
            // Replace with your own dialogue system later
        }

    } else {
        can_interact = false;
    }
}

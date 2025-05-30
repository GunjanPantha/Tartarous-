if (game_over) {
    if (keyboard_check_pressed(vk_enter)) {
        room_goto(Room3); // Restart game when Enter is pressed
    }
}
if (global.boss_dead && active) {
    // Move player to Room4 and set position after transition
    global.targetX = targetX; // Save these globally if needed
    global.targetY = targetY;
    room_goto(Room4);
} else {
    popup_timer = room_speed * 3;
}

/// obj_warp - Collision with obj_player1
if (global.current_music != noone) {
    audio_stop_sound(global.current_music);
    global.current_music = noone; // Reset so obj_music_controller triggers new track
}
room_goto(Room4);

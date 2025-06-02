var new_music = noone;

switch (room) {
    case rm_title:
        new_music = snd_menu;
        break;
    case Room1:
        new_music = snd_dungeon;
        break;
    case Room3:
        new_music = snd_hub;
        break;
	case Room4:
		new_music = snd_dungeon;
		break;
}

// Only switch if new_music is valid and different
if (new_music != noone && global.current_music != new_music) {
    if (global.current_music != noone) {
        audio_stop_sound(global.current_music);
    }

    global.current_music = new_music;
    audio_play_sound(global.current_music, 1, true);
}

// Stop current music (optional)
audio_stop_all();

// Play different music depending on the room
switch (room) {
    case rm_title:
        audio_play_sound(snd_menu, 1, true);
        break;
    case Room1:
        audio_play_sound(snd_dungeon, 1, true);
        break;
    case Room3:
        audio_play_sound(snd_hub, 1, true);
        break;
}

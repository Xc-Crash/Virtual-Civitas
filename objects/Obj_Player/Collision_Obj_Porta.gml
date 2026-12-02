if (room_exists(room_next(room))) {
     audio_stop_sound(SD_Jogo);
     audio_play_sound(Sd_Prefeitura, 0, true);
	room_goto_next();
}

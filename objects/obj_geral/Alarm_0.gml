audio_id = audio_play_sound(msc_fundo, 1, false);

var vol_final = (global.volume_geral / 100) * (global.volume_musica / 100);

audio_sound_gain(audio_id, 0, 0);
audio_sound_gain(audio_id, vol_final, 1500);

estado_audio = "tocando";

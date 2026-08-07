function scr_tocar_sfx(_som)
{
    var audio = audio_play_sound(_som, 1, false);

    var vol = (global.volume_geral / 100) * (global.volume_sfx / 100);

    audio_sound_gain(audio, vol, 0);

    return audio;
}

if (estado_audio == "tocando" && audio_id != noone)
{
    var duracao = audio_sound_length(msc_fundo);
    var tempo = audio_sound_get_track_position(audio_id);

    // quando estiver a 1.5s do fim → fade-out
    if (duracao - tempo <= 1.5)
    {
        audio_sound_gain(audio_id, 0, 1500);
        estado_audio = "fadeout";
    }
}

// quando terminou completamente
if (estado_audio == "fadeout" && !audio_is_playing(audio_id))
{
    estado_audio = "esperando";
    alarm[0] = delay_reinicio;
}
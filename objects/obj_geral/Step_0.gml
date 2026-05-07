//if (estado_audio == "tocando" && audio_id != noone)
//{
//    var duracao = audio_sound_length(msc_fundo);
//    var tempo = audio_sound_get_track_position(audio_id);

//    // quando estiver a 1.5s do fim → fade-out
//    if (duracao - tempo <= 1.5)
//    {
//        audio_sound_gain(audio_id, 0, 1500);
//        estado_audio = "fadeout";
//    }
//}

//// quando terminou completamente
//if (estado_audio == "fadeout" && !audio_is_playing(audio_id))
//{
//    estado_audio = "esperando";
//    alarm[0] = delay_reinicio;
//}

var em_menu = (
    global.estado_atual_jogo == ESTADO_JOGO.MENU
    || global.estado_atual_jogo == ESTADO_JOGO.MENU_FASES
    || global.estado_atual_jogo == ESTADO_JOGO.MENU_AJUSTES
    || global.estado_atual_jogo == ESTADO_JOGO.PAUSE
);

if (em_menu)
{
    // =========================
    // LÓGICA DA MÚSICA
    // =========================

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
}
else
{
    // se saiu do menu/pause, para a música
    if (audio_id != noone && audio_is_playing(audio_id))
    {
        audio_stop_sound(audio_id);
    }

    estado_audio = "esperando";
}
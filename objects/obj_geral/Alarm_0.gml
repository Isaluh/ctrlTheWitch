var musica_desejada = noone;

if (
    global.estado_atual_jogo == ESTADO_JOGO.MENU
    || global.estado_atual_jogo == ESTADO_JOGO.MENU_FASES
    || global.estado_atual_jogo == ESTADO_JOGO.MENU_AJUSTES
    || global.estado_atual_jogo == ESTADO_JOGO.MENU_GUIA
    || global.estado_atual_jogo == ESTADO_JOGO.PAUSE
)
{
    musica_desejada = msc_fundo;
}
else if (global.estado_atual_jogo == ESTADO_JOGO.FASE || global.estado_atual_jogo == ESTADO_JOGO.MINIGAME)
{
    musica_desejada = msc_fase;
}

if (musica_desejada != noone)
{
    audio_id = audio_play_sound(musica_desejada, 1, false);

    var vol_final = (global.volume_geral / 100)
                  * (global.volume_musica / 100);

    audio_sound_gain(audio_id, 0, 0);
    audio_sound_gain(audio_id, vol_final, 1500);

    musica_atual = musica_desejada;
    estado_audio = "tocando";
}
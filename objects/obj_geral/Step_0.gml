var em_menu = (
    global.estado_atual_jogo == ESTADO_JOGO.MENU
    || global.estado_atual_jogo == ESTADO_JOGO.MENU_FASES
    || global.estado_atual_jogo == ESTADO_JOGO.MENU_AJUSTES
    || global.estado_atual_jogo == ESTADO_JOGO.MENU_GUIA
	|| global.estado_atual_jogo == ESTADO_JOGO.MENU_ESTATISTICAS
    || global.estado_atual_jogo == ESTADO_JOGO.PAUSE
);

var em_fase = (
    global.estado_atual_jogo == ESTADO_JOGO.FASE || global.estado_atual_jogo == ESTADO_JOGO.MINIGAME
);

// Define qual música deve tocar
var musica_desejada = noone;

if (em_menu)
{
    musica_desejada = msc_fundo;
}
else if (em_fase)
{
    musica_desejada = msc_fase;
}

// Se não deve tocar música, para tudo
if (musica_desejada == noone)
{
    if (audio_id != noone)
    {
        audio_stop_sound(audio_id);
        audio_id = noone;
    }

    estado_audio = "esperando";
    exit;
}

// Se a música atual não corresponde à desejada,
// para a anterior para iniciar a nova.
if (estado_audio == "tocando" && audio_id != noone)
{
    if (audio_is_playing(audio_id))
    {
        // Detecta troca de música pelo estado
        if (musica_atual != musica_desejada)
        {
            audio_stop_sound(audio_id);
            audio_id = noone;
            estado_audio = "esperando";
        }
    }
    else
    {
        estado_audio = "esperando";
        audio_id = noone;
    }
}

// Inicia o tempo de espera para tocar novamente
if (estado_audio == "esperando")
{
    alarm[0] = delay_reinicio;
    estado_audio = "aguardando";
}

// Controla o fade-out quando a música está tocando
if (estado_audio == "tocando" && audio_id != noone)
{
    if (musica_atual == musica_desejada)
    {
        var duracao = audio_sound_length(musica_atual);
        var tempo = audio_sound_get_track_position(audio_id);

        if (duracao - tempo <= 1.5 && estado_audio != "fadeout")
        {
            audio_sound_gain(audio_id, 0, 1500);
            estado_audio = "fadeout";
        }
    }
}

// Quando a música terminar, agenda a próxima reprodução
if (estado_audio == "fadeout" && audio_id != noone)
{
    if (!audio_is_playing(audio_id))
    {
        audio_id = noone;
        estado_audio = "esperando";
        alarm[0] = delay_reinicio;
    }
}
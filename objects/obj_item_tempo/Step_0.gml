event_inherited();

if (em_tempo && global.estado_atual_jogo == ESTADO_JOGO.FASE)
{
    tempo.correndo -= delta_time / 1000000;

    if (tempo.correndo <= 0)
    {
        tempo.correndo = 0;

        em_tempo = false;
        possivel_pegar = true;
		palavra.bloqueada = false
		scr_tocar_sfx(snd_item_completo)
    }
}
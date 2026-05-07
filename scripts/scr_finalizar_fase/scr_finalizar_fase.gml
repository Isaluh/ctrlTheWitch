function scr_finalizar_fase()
{
    var estado = global.estado_fase;
    var fase = estado.fase_dados;

    var progresso = estado.mana_pego / fase.mana_objetivo;
    progresso = clamp(progresso, 0, 1);

    show_debug_message("Progresso: " + string(progresso));

    // calcula estrelas (0 a 3)
    var mana_ganha = floor(progresso * 3);

    mana_ganha = clamp(mana_ganha, 0, 3);

    // garante pelo menos 1 se completou algo mínimo
    if (mana_ganha > 0)
    {
        global.mana_total += mana_ganha;
    }

    // marca fase como completa SOMENTE se ganhou pelo menos 1
    if (mana_ganha > 0)
    {
        estado.fase_completa = true;
    }

    // salva progresso máximo liberado
    if (fase.id >= global.save.fase_maxima)
    {
        global.save.fase_maxima = fase.id;
    }

    // troca estado do jogo
    global.estado_jogo.fase = false;
    global.estado_jogo.compra = true;
}
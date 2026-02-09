function scr_finalizar_fase()
{
    var estado = global.estado_fase;

    estado.fase_completa =
        (estado.mana_pego >= estado.fase_dados.mana_objetivo);

	var p = _estado_fase.mana_pego / _estado_fase.fase_dados.mana_objetivo;
    estado.mana_compra = clamp(floor(p * 3), 0, 3);

    global.estado_jogo.fase   = false;
    global.estado_jogo.compra = true;
}

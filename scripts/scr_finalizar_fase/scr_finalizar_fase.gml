function scr_finalizar_fase()
{
	//verificar se conseguiu no minimo 1 mana_compra pra passar de fase
	//adiciomar em mana_compra
	var p = _estado_fase.mana_pego / _estado_fase.fase_dados.mana_objetivo;
	show_debug_message(p)
    //global.mana_compra = global.mana_compra + (clamp(floor(p * 3), 0, 3));
	
	//se passou
    var estado = global.estado_fase;

    estado.fase_completa = true;

	//fazer outros calculos necessarios
	//abrir tela de fim

    global.estado_jogo.fase   = false;
    global.estado_jogo.compra = true;
}

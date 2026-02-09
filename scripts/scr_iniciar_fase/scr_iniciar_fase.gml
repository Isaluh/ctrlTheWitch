function scr_iniciar_fase(_idx)
{
    //global.fase_atual = global.fases[_idx];
	
	//global.estado_fase = scr_estado_fase(fase_atual);

    //global.fase = global.fase_atual.id;
    //global.slots_max = global.fase_atual.slots_max;
    //global.mana = 0;
    //global.mana_max = global.fase_atual.mana_objetivo;
	//global.fase_tempo = fase.tempo_max;
	
	//global.estado_jogo.fase   = true;
    //global.estado_jogo.compra = false;

	//show_debug_message("Fase atual: " + string(global.fase));
    //show_debug_message("Slots máximos: " + string(global.slots_max));
    //show_debug_message("Mana atual: " + string(global.mana));
    //show_debug_message("Mana máxima: " + string(global.mana_max));
	
	global.fase_atual = _idx;
	var fase = global.fases[global.fase_atual];

    global.estado_fase =
        scr_estado_fase(global.fases[_idx]);

    global.estado_jogo.fase     = true;
	
	show_debug_message("Fase atual: " + string(fase.id));
	show_debug_message("Slots máximos: " + string(fase.slots));
	show_debug_message("Mana objetivo: " + string(fase.mana_objetivo));
	show_debug_message("Em fase: " + string(global.estado_jogo.fase));
}

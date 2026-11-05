function scr_finalizar_fase()
{
    var estado = global.estado_fase;
	var fase = global.fases[global.fase_atual];

    var progresso = estado.mana_pego / fase.mana_objetivo;
    progresso = clamp(progresso, 0, 1);

    show_debug_message("Progresso: " + string(progresso));

    // calcula estrelas (0 a 3)
    var mana_ganha = floor(progresso * 3);

    mana_ganha = clamp(mana_ganha, 0, 3);

    // garante pelo menos 1 se completou algo mínimo
    if (mana_ganha > 0)
    {
        global.mana_compra += mana_ganha;
		
		// marca fase como completa SOMENTE se ganhou pelo menos 1
		show_debug_message("fase completa ein!!!!")
		scr_tocar_sfx(snd_fim_fase_certo)
        estado.fase_completa = true;
		
		// salva progresso máximo liberado
	    if (fase.id >= global.fase_maxima)
	    {
	        global.fase_maxima = fase.id;
	    }
    }
	else{
		scr_tocar_sfx(snd_fim_fase_erro)
	}
    
	var digitacao =
    instance_find(obj_digitacao_controller, 0);

	var soma_wpm = 0;

	var total_wpms =
	    ds_list_size(digitacao.stats.wpms);

	for (var i = 0; i < total_wpms; i++)
	{
	    soma_wpm += digitacao.stats.wpms[| i];
	}

	if (total_wpms > 0)
	{
	    estado.wpm =
	        round(soma_wpm / total_wpms);
	}
	else
	{
	    estado.wpm = 0;
	}

	estado.precisao =
	    round(
	        (digitacao.stats.teclas_corretas
	        / max(1, digitacao.stats.total_teclas))
	        * 100
	    );

    show_debug_message("WPM FINAL: " + string(estado.wpm));
    show_debug_message("PRECISAO: " + string(estado.precisao));
	
	scr_save_game(fase.id, estado);
	scr_montar_info_fim_fase()

    // troca estado do jogo
    global.estado_atual_jogo = ESTADO_JOGO.FIM_FASE
	
	//tirar tudo do inventario, devolver player pro estado inicial
	ds_list_clear(global.inventario);
	obj_player.x = 716;
	obj_player.y = 315;
}
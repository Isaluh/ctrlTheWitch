
function scr_finalizar_fase()
{
    var estado = global.estado_fase;
    var fase = global.fases[global.fase_atual];

    var progresso = estado.mana_pego / fase.mana_objetivo;
    progresso = clamp(progresso, 0, 1);

    // Calcula estrelas desta tentativa
    var mana_ganha = floor(progresso * 3);
    mana_ganha = clamp(mana_ganha, 0, 3);

    // Carrega o melhor resultado anterior dessa fase
    var dados_anteriores = scr_load_game(fase.id);

    var mana_anterior = 0;

	if (is_struct(dados_anteriores))
	{
		if (variable_struct_exists(dados_anteriores, "mana_ganha"))
		{
		    mana_anterior = dados_anteriores.mana_ganha;
		}
	}

    // Calcula somente a diferença
    var diferenca_mana = max(0, mana_ganha - mana_anterior);

    // Atualiza o melhor resultado
    estado.mana_ganha = max(mana_anterior, mana_ganha);

    // Adiciona somente a diferença ao total
    if (diferenca_mana > 0)
    {
        global.mana_compra += diferenca_mana;
    }

    // Marca fase completa
    if (mana_ganha > 0)
    {
        estado.fase_completa = true;

        scr_tocar_sfx(snd_fim_fase_certo);

        if (fase.id >= global.fase_maxima)
        {
            global.fase_maxima = fase.id;
        }
    }
    else
    {
        scr_tocar_sfx(snd_fim_fase_erro);
    }

    // =====================================
    // RESTANTE DO SEU CÓDIGO
    // =====================================

    var digitacao = instance_find(obj_digitacao_controller, 0);

    var soma_wpm = 0;
    var total_wpms = ds_list_size(digitacao.stats.wpms);

    for (var i = 0; i < total_wpms; i++)
    {
        soma_wpm += digitacao.stats.wpms[| i];
    }

    if (total_wpms > 0)
    {
        estado.wpm = round(soma_wpm / total_wpms);
    }
    else
    {
        estado.wpm = 0;
    }

    estado.precisao = round(
        (digitacao.stats.teclas_corretas /
        max(1, digitacao.stats.total_teclas)) * 100
    );

    //show_debug_message("WPM FINAL: " + string(estado.wpm));
    //show_debug_message("PRECISAO: " + string(estado.precisao));
    //show_debug_message("Mana da tentativa: " + string(mana_ganha));
    //show_debug_message("Mana anterior: " + string(mana_anterior));
    //show_debug_message("Mana adicionada: " + string(diferenca_mana));

    scr_save_game(fase.id, estado);
    scr_montar_info_fim_fase();

    global.estado_atual_jogo = ESTADO_JOGO.FIM_FASE;

    ds_list_clear(global.inventario);
    obj_player.x = 716;
    obj_player.y = 315;
}

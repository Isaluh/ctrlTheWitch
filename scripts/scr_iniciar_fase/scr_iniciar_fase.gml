function scr_iniciar_fase(_idx)
{
	if (_idx < 0 || _idx >= array_length(global.fases))
    {
        //show_debug_message(
        //    "ERRO: índice de fase inválido: " + string(_idx)
        //);
        return;
    }
	
    global.fase_atual = _idx;

    var fase = global.fases[_idx];

    // cria estado runtime
    global.estado_fase = scr_estado_fase(fase);

    // reset visual
    mana_visual = 0;

    // limpar entidades antigas
	with (obj_npc_parent)
	{
	    instance_destroy();
	}
	
	var digitacao = instance_find(obj_digitacao_controller, 0);
	if (digitacao != noone)
	{
	    digitacao.stats.iniciou = false;
	    digitacao.stats.tempo_inicio = 0;

	    digitacao.stats.teclas_corretas = 0;
	    digitacao.stats.teclas_erradas = 0;
	    digitacao.stats.total_teclas = 0;
	    digitacao.stats.caracteres_corretos = 0;

	    ds_list_clear(digitacao.stats.wpms);

	    digitacao.stats.precisao = 100;
	}

    //show_debug_message("Iniciando fase " + string(fase.id));
}
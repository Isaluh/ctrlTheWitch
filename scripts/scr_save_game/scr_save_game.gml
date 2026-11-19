function scr_save_game(fasesalvar, dadosFase)
{
    ini_open("fases.sav");

    // ===== GERAL =====
    ini_write_real("Geral", "fase_maxima", global.fase_maxima);
    ini_write_real("Geral", "mana_compra", global.mana_compra);
    ini_write_real("Geral", "slots", global.slots);
	
	var texto = "";
	for (var i = 0; i < ds_list_size(global.palavras.erradas); i++)
	{
	    if (i > 0) texto += "|";
	    texto += global.palavras.erradas[| i];
	}

	ini_write_string("Geral", "palavras_erradas", texto);
	//colocar as melhorias compradas

    var fase_str = string(fasesalvar);
    while (string_length(fase_str) < 2)
    {
        fase_str = "0" + fase_str;
    }

    var sec = "Fase" + fase_str;

    // Lê quanto já estava salvo
    var mana_salva = ini_read_real(sec, "mana_pego", 0);

    // Só salva se o novo resultado for igual ou melhor
    if (dadosFase.mana_pego >= mana_salva)
    {
        ini_write_real(sec, "mana_pego", dadosFase.mana_pego);
        ini_write_real(sec, "tempo_correndo", dadosFase.tempo_correndo);
        ini_write_real(sec, "wpm", dadosFase.wpm);
        ini_write_real(sec, "precisao", dadosFase.precisao);
        ini_write_real(sec, "palavras_completadas", dadosFase.palavras_completadas);
        ini_write_real(sec, "palavras_erradas", dadosFase.palavras_erradas);
        ini_write_real(sec, "npc_restantes", dadosFase.npc_restantes);
        ini_write_real(sec, "fase_completa", dadosFase.fase_completa);

        //show_debug_message("Save atualizado!");
    }
    else
    {
        //show_debug_message("Save ignorado. Mana anterior era melhor.");
    }

    ini_close();

	with(obj_menu){
		ds_list_clear(info_menu_fases)
		ds_list_add(info_menu_fases,
			{texto: "01", x: 0.235, y: 0.4, variacao: TIPO_FONTE.ACAO, acao: "01"},
			{texto: "02", x: 0.338, y: 0.4, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima <= 1, acao: "02"},
			{texto: "03", x: 0.444, y: 0.4, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima <= 2, acao: "03"},
			{texto: "04", x: 0.55, y: 0.4, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima <= 3, acao: "04"},
			{texto: "05", x: 0.653, y: 0.4, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima <= 4, acao: "05"},
			{texto: "06", x: 0.755, y: 0.4, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima <= 5, acao: "06"},
	
			{texto: "07", x: 0.235, y: 0.609, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima <= 6, acao: "07"},
			{texto: "08", x: 0.338, y: 0.609, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima <= 7, acao: "08"},
			{texto: "09", x: 0.444, y: 0.609, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima <= 8, acao: "09"},
			{texto: "10", x: 0.55, y: 0.609, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima <= 9, acao: "10"},
			{texto: "Bônus", x: 0.653, y: 0.609, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima <= 10, acao: "Bônus"},
		    {texto: "X", x: 0.755, y: 0.609, bloqueada: true},

		    {texto: "", desenho: spr_enter, x: 0.5, y: 0.78, visivel: false, acao: "enter"},
		    {texto: "Voltar", variacao: TIPO_FONTE.ACAO, x: 0.5, y: 0.83, acao: "Voltar"},
		)}
}
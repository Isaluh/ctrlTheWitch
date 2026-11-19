if(global.compra){
	global.estado_atual_jogo = ESTADO_JOGO.COMPRA
		
	ds_list_clear(info_compra_fase);
	ds_list_add(info_compra_fase,
		{texto: "", desenho: "obj_mana", x: 0.8, y: 0.05, color: c_white, variacao: TIPO_FONTE.ACAO},
		{texto: "Inventário [ 3", desenho: "mana", x: 0.08, y: 0.12, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Inventário", bloqueada: global.slots >= 8},
		{texto: "Pacote [ 5", desenho: "mana", x: 0.53, y: 0.18, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Pacote", visivel: global.fase_atual >= 3, bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.PACOTE)},
		{texto: "Caldeirão [ 6", desenho: "mana", x: 0.13, y: 0.46, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Caldeirão", visivel: global.fase_atual >= 7, bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.CALDEIRAO)},
		{texto: "Decoração [ 10", desenho: "mana", x: 0.5, y: 0.64, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Decoração", bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.DECORACAO)},
		{texto: "Gorjeta [ 15", desenho: "mana", x: 0.82, y: 0.72, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Gorjeta", bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.GORJETA)},
		{texto: "Pronto", x: 0.9, y: 0.04, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Pronto"},
	)
	scr_melhorias();
	with(obj_interacao){
		if(tipo_interacao == TIPO_INTERACAO.ITEM){
			palavra.visivel = false
		}
	}
}

function fase_ir_para(alvo){
	if (alvo == "Menu") {
		global.estado_atual_jogo = ESTADO_JOGO.MENU
		room_goto(rm_menu)
    }else if (alvo == "Iniciar") {
        global.estado_atual_jogo = ESTADO_JOGO.FASE
		scr_iniciar_fase(global.fase_atual)
    } else if (alvo == "novamente") {
		scr_limpar_fase()
        global.estado_atual_jogo = ESTADO_JOGO.INICIO_FASE
		scr_iniciar_fase(global.fase_atual)
			
			global.estado_fase = scr_load_game(global.fase_atual);
			fase = scr_descricao_inicio_fase(global.fase_atual)
			ds_list_clear(info_inicio_fase)
			ds_list_add(info_inicio_fase,
				{texto: fase.titulo, x: 0.5, y: 0.35, color: c_black, variacao: TIPO_FONTE.TITULO},
				{texto: "", desenho: "obj_mana", x: 0.5, y: 0.43},
				{texto: "", desenho: "obj_mana_cortados", x: 0.5, y: 0.49},
				{texto: fase.descricao, x: 0.5, y: 0.55, color: c_black, variacao: TIPO_FONTE.SUBTITULO, align: fa_center},
				{texto: "Menu", x: 0.616, y: 0.765,  variacao: TIPO_FONTE.ACAO, acao: "Menu"},
				{texto: "Iniciar", x: 0.717, y: 0.765, variacao: TIPO_FONTE.ACAO, acao: "Iniciar"},
			)
		room_restart()
	} else if (alvo == "Continuar") {
        global.estado_atual_jogo = ESTADO_JOGO.FASE
    } else if (alvo == "Próximo") { 
		global.estado_atual_jogo = ESTADO_JOGO.COMPRA
		
		ds_list_clear(info_compra_fase);
			ds_list_add(info_compra_fase,
			{texto: "", desenho: "obj_mana", x: 0.8, y: 0.05, color: c_white, variacao: TIPO_FONTE.ACAO},
			{texto: "Inventário [ 3", desenho: "mana", x: 0.08, y: 0.12, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Inventário", bloqueada: global.slots >= 8},
			{texto: "Pacote [ 5", desenho: "mana", x: 0.53, y: 0.18, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Pacote", visivel: global.fase_atual >= 3, bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.PACOTE)},
			{texto: "Caldeirão [ 6", desenho: "mana", x: 0.13, y: 0.46, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Caldeirão", visivel: global.fase_atual >= 7, bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.CALDEIRAO)},
			{texto: "Decoração [ 10", desenho: "mana", x: 0.5, y: 0.64, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Decoração", bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.DECORACAO)},
			{texto: "Gorjeta [ 15", desenho: "mana", x: 0.82, y: 0.72, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Gorjeta", bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.GORJETA)},
			{texto: "Pronto", x: 0.9, y: 0.04, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Pronto"},
		)
		scr_melhorias();
		with(obj_interacao){
			if(tipo_interacao == TIPO_INTERACAO.ITEM){
				palavra.visivel = false
			}
		}
    }
	else if (alvo == "Créditos") { 
		global.digitado = "";
		global.alvo = noone;
		ds_list_clear(global.palavras_validas);
		global.estado_atual_jogo = ESTADO_JOGO.MENU_CREDITOS;
		room_goto(rm_creditos);
    }
	else if (alvo == "FIM") { 
		fim = true;
		tempo_fim = 0;
    }
}

if (fim) {
    tempo_fim++;

    if (keyboard_check_pressed(vk_enter) || tempo_fim >= duracao_fim) {
        fim = false;

        global.digitado = "";
        global.alvo = noone;
        ds_list_clear(global.palavras_validas);

        global.estado_atual_jogo = ESTADO_JOGO.MENU;
        room_goto(rm_menu);
    }
}

function add_melhoria(alvo){
	if(alvo == "Cancelar"){
		janela_melhoria = noone
	}
	else if(alvo == "Comprar"){
		global.mana_compra = global.mana_compra - janela_melhoria.custo
		//show_debug_message(global.mana_compra)
		acao_melhoria(janela_melhoria.nome)
		janela_melhoria = noone
		
		ds_list_clear(info_compra_fase);
		ds_list_add(info_compra_fase,
			{texto: "", desenho: "obj_mana", x: 0.8, y: 0.05, color: c_white, variacao: TIPO_FONTE.ACAO},
			{texto: "Inventário [ 3", desenho: "mana", x: 0.08, y: 0.12, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Inventário", bloqueada: global.slots >= 8},
			{texto: "Pacote [ 5", desenho: "mana", x: 0.53, y: 0.18, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Pacote", visivel: global.fase_atual >= 3, bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.PACOTE)},
			{texto: "Caldeirão [ 6", desenho: "mana", x: 0.13, y: 0.46, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Caldeirão", visivel: global.fase_atual >= 7, bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.CALDEIRAO)},
			{texto: "Decoração [ 10", desenho: "mana", x: 0.5, y: 0.64, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Decoração", bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.DECORACAO)},
			{texto: "Gorjeta [ 15", desenho: "mana", x: 0.82, y: 0.72, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Gorjeta", bloqueada: obj_interacao.verificar_melhoria(TIPO_MELHORIAS.GORJETA)},
			{texto: "Pronto", x: 0.9, y: 0.04, color: c_white, variacao: TIPO_FONTE.ACAO, acao: "Pronto"},
		)
	}
	else if(alvo == "Pronto") acao_melhoria(alvo)
	
	for (var i = 0; i < ds_list_size(global.melhorias); i++)
    {
        var melhoria = global.melhorias[| i];

        if (melhoria.nome == alvo)
        {
            janela_melhoria = melhoria;
			
			ds_list_clear(info_item_compra)
		    ds_list_add(info_item_compra,
				{texto: janela_melhoria.nome, x: 0.5, y: 0.38, color: c_black, variacao: TIPO_FONTE.TITULO},
				{texto: janela_melhoria.descricao, x: 0.5, y: 0.45, color: c_black, variacao: TIPO_FONTE.SUBTITULO},
				{texto: "Custo: " + string(janela_melhoria.custo), color: c_black, variacao: TIPO_FONTE.SUBTITULO, x: 0.5, y: 0.55},
				{texto: "", desenho: "mana", x: 0.54, y: 0.545, align: fa_center},
	
				{texto: "Cancelar", x: 0.616, y: 0.78, variacao: TIPO_FONTE.ACAO, acao: "Cancelar"},
				{texto: "Comprar", x: 0.717, y: 0.78, variacao: TIPO_FONTE.ACAO, acao: "Comprar", bloqueada: global.mana_compra < janela_melhoria.custo},
			)
			
            return;
        }
    }
}

function acao_melhoria(alvo){

	switch(alvo){
		case "Inventário":
			global.slots += 1
			with(obj_inventario_controller) atualizar_inventario()
			ini_open("fases.sav");
			ini_write_real("Geral", "slots", global.slots);
			ini_write_real("Geral", "mana_compra", global.mana_compra);
			ini_close();
			//show_debug_message(global.slots)
			break;
		case "Caldeirão":
		
		    if (!obj_interacao.verificar_melhoria(TIPO_MELHORIAS.CALDEIRAO))
		    {
		        // Registra melhoria
		        array_push(global.melhorias_tipos, TIPO_MELHORIAS.CALDEIRAO);

		        // Aplica imediatamente
		        with (obj_caldeirao)
		        {
		            tempo.max *= 0.95;
		            tempo.correndo = min(tempo.correndo, tempo.max);
		        }

		        // Salva melhorias
		        var dados = "";

		        for (var i = 0; i < array_length(global.melhorias_tipos); i++)
		        {
		            if (i > 0) dados += "|";

		            dados += string(global.melhorias_tipos[i]);
		        }

		        ini_open("fases.sav");

		        ini_write_string("Geral", "melhorias", dados);
				ini_write_real("Geral", "mana_compra", global.mana_compra);

		        ini_close();
		    }
			break;
		case "Pacote":
			//show_debug_message("dentro de pacote")
		    if (!obj_interacao.verificar_melhoria(TIPO_MELHORIAS.PACOTE))
		    {
				//show_debug_message("adicionando pacote")
				
		        // Registra melhoria
		        array_push(global.melhorias_tipos, TIPO_MELHORIAS.PACOTE);

		        // Aplica imediatamente
		        with (obj_saco)
		        {
		            melhoria_verificada = false
		        }

		        // Salva melhorias
		        var dados = "";

		        for (var i = 0; i < array_length(global.melhorias_tipos); i++)
		        {
		            if (i > 0) dados += "|";

		            dados += string(global.melhorias_tipos[i]);
		        }

		        ini_open("fases.sav");

		        ini_write_string("Geral", "melhorias", dados);
				ini_write_real("Geral", "mana_compra", global.mana_compra);

		        ini_close();
		    }
			break;
		case "Decoração":
		    if (!obj_interacao.verificar_melhoria(TIPO_MELHORIAS.DECORACAO))
		    {

		        // Registra melhoria
		        array_push(global.melhorias_tipos, TIPO_MELHORIAS.DECORACAO);

		        // Aplica imediatamente
		        with (obj_itens_decoracao)
		        {
		            visivel = true
		        }

		        // Salva melhorias
		        var dados = "";

		        for (var i = 0; i < array_length(global.melhorias_tipos); i++)
		        {
		            if (i > 0) dados += "|";

		            dados += string(global.melhorias_tipos[i]);
		        }

		        ini_open("fases.sav");

		        ini_write_string("Geral", "melhorias", dados);
				ini_write_real("Geral", "mana_compra", global.mana_compra);

		        ini_close();
		    }
			break;
		case "Gorjeta":

		    if (!obj_interacao.verificar_melhoria(TIPO_MELHORIAS.GORJETA))
		    {
		        // Registra melhoria
		        array_push(global.melhorias_tipos, TIPO_MELHORIAS.GORJETA);

		        // Aplica imediatamente
				with(obj_placaGor){
					visivel = true
				}

		        // Salva melhorias
		        var dados = "";

		        for (var i = 0; i < array_length(global.melhorias_tipos); i++)
		        {
		            if (i > 0) dados += "|";

		            dados += string(global.melhorias_tipos[i]);
		        }

		        ini_open("fases.sav");

		        ini_write_string("Geral", "melhorias", dados);
				ini_write_real("Geral", "mana_compra", global.mana_compra);

		        ini_close();
		    }
			break;
		case "Pronto":
			global.estado_atual_jogo = ESTADO_JOGO.INICIO_FASE
			if(global.compra){
				global.compra = false
			}else{
				if(global.fase_maxima > global.fase_atual){
					global.fase_atual += 1
				}
			}
			
			scr_iniciar_fase(global.fase_atual)
			
			global.estado_fase = scr_load_game(global.fase_atual);
			fase = scr_descricao_inicio_fase(global.fase_atual)
			ds_list_clear(info_inicio_fase)
			ds_list_add(info_inicio_fase,
				{texto: fase.titulo, x: 0.5, y: 0.35, color: c_black, variacao: TIPO_FONTE.TITULO},
				{texto: "", desenho: "obj_mana", x: 0.5, y: 0.43},
				{texto: "", desenho: "obj_mana_cortados", x: 0.5, y: 0.49},
				{texto: fase.descricao, x: 0.5, y: 0.55, color: c_black, variacao: TIPO_FONTE.SUBTITULO, align: fa_center},
				{texto: "Menu", x: 0.616, y: 0.765,  variacao: TIPO_FONTE.ACAO, acao: "Menu"},
				{texto: "Iniciar", x: 0.717, y: 0.765, variacao: TIPO_FONTE.ACAO, acao: "Iniciar"},
			)
			
			with (obj_interacao)
			{
				atualizar_visibilidade_itens();
			}
			room_restart();
			break;
	}
	
}

if (global.estado_atual_jogo == ESTADO_JOGO.FASE || global.estado_atual_jogo == ESTADO_JOGO.MINIGAME)
{
	
	var objetivo = global.fases[global.fase_atual].mana_objetivo;

    // trava no máximo
    if (global.estado_fase.mana_pego > objetivo)
        global.estado_fase.mana_pego = objetivo;

    // Só atualiza o tempo da fase se NÃO estiver no minigame
    if (global.estado_atual_jogo == ESTADO_JOGO.FASE)
    {
        global.estado_fase.tempo_correndo += delta_time / 1000000;

        var tempo_limite = global.fases[global.fase_atual].tempo;
        var tempo_total = global.estado_fase.tempo_correndo;

        // tempo visual da HUD
        global.estado_fase.tempo_restante = max(0, tempo_limite - tempo_total);

        // impede novos NPCs
        if (tempo_total >= tempo_limite)
        {
            global.estado_fase.spawn_encerrado = true;
        }

        // acabou tudo
        if (global.estado_fase.spawn_encerrado
        && !instance_exists(obj_npc_parent))
        {
            scr_finalizar_fase();
        }
		
		var alvo = global.estado_fase.mana_pego;
        var velocidade = 10;

        mana_visual = lerp(
            mana_visual,
            alvo,
            velocidade * (delta_time / 1000000)
        );

        // trava final
        if (abs(mana_visual - alvo) < 0.01)
        {
            mana_visual = alvo;
        }
    }
}


function scr_montar_info_fim_fase()
{
    ds_list_clear(info_fim_fase)

    var tempo = global.estado_fase.tempo_correndo;
    var mana = global.estado_fase.mana_pego;
    var wpm = global.estado_fase.wpm;
    var precisao = global.estado_fase.precisao;
    var ok = global.estado_fase.palavras_completadas;
    var err = global.estado_fase.palavras_erradas;
	var sucess = global.estado_fase.fase_completa

    ds_list_add(info_fim_fase,
        {texto: sucess ? "Muito bem!": "Que pena!", x: 0.5, y: 0.35, color: c_black, variacao: TIPO_FONTE.TITULO},
		{texto: "", desenho: "obj_mana", x: 0.5, y: 0.43},
		{texto: "", desenho: "obj_mana_cortados", x: 0.5, y: 0.49},
		
		{texto: "Tempo: " + string(tempo), x: 0.4, y: 0.55, align: fa_left, color: c_black, variacao: TIPO_FONTE.SUBTITULO},
		{texto: "Mana: " + string(mana), x: 0.4, y: 0.6, align: fa_left, color: c_black, variacao: TIPO_FONTE.SUBTITULO},
		{texto: "WPM: " + string(wpm), x: 0.4, y: 0.65, align: fa_left, color: c_black, variacao: TIPO_FONTE.SUBTITULO},
		{texto: "Precisão: " + string(precisao), x: 0.52, y: 0.55, align: fa_left, color: c_black, variacao: TIPO_FONTE.SUBTITULO},
		{texto: "Palavras completas: " + string(ok), x: 0.52, y: 0.6, align: fa_left, color: c_black, variacao: TIPO_FONTE.SUBTITULO},
		{texto: "Palavras erradas: " + string(err), x: 0.52, y: 0.65, align: fa_left, color: c_black, variacao: TIPO_FONTE.SUBTITULO},

        {texto: "Menu", x: 0.515, y: 0.766, variacao: TIPO_FONTE.ACAO, acao: "Menu"},
	    {texto: "Ir novamente", x: 0.615, y: 0.766, variacao: TIPO_FONTE.ACAO, acao: "novamente"},
	    {texto: "Próximo", x: 0.717, y: 0.766, variacao: TIPO_FONTE.ACAO, bloqueada: !sucess, visivel: global.fase_atual < 9, acao: "Próximo"},
		{texto: "Créditos", x: 0.717, y: 0.766, variacao: TIPO_FONTE.ACAO, bloqueada: !sucess, visivel: global.fase_atual == 9, acao: "Créditos"},
		{texto: "FIM", x: 0.717, y: 0.766, variacao: TIPO_FONTE.ACAO, bloqueada: !sucess, visivel: global.fase_atual == 10, acao: "FIM"}
    );
}
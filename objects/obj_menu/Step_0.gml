function menu_ir_para(alvo){
	show_debug_message("dentro de menu ir para " + string(alvo))
	switch(global.estado_atual_jogo){
		case ESTADO_JOGO.MENU:
			switch (alvo){
				case "Novo" :
					if(global.fase_maxima > 0){
						apagar_progresso = true
						show_debug_message("Deseja apagar e começar tudo dnv?")
					}
					else{
						apagar_progresso = false
						global.estado_atual_jogo = ESTADO_JOGO.INICIO_FASE
						room_goto(rm_fase)
						scr_iniciar_fase(global.fase_atual)
						show_debug_message("exibir room de fase (model de reiniciar o progresso)");
					}
				break
				case "Cancelar" :
					apagar_progresso = false
				break
				case "Apagar" :
					if (file_exists("fases.sav"))
				    {
				        file_delete("fases.sav");
				    }

				    global.fase_maxima = 0;
				    global.fase_atual = 0;
				    global.mana_compra = 0;
				    global.slots = 2;
					apagar_progresso = false
					
					ds_list_clear(info_menu)
					ds_list_add(info_menu,
						{texto: "Novo Jogo", variacao: TIPO_FONTE.ACAO, x: 0.9, y: 0.38, acao: "Novo"},
						{texto: "Continuar", variacao: TIPO_FONTE.ACAO, x: 0.733, y: 0.312, bloqueada: global.fase_maxima == noone || global.fase_maxima == 0 || global.fase_maxima == 11, acao: "Continuar"},
						{texto: "Fases", variacao: TIPO_FONTE.ACAO, x: 0.58, y: 0.76, acao: "Fases"},
						{texto: "Estatísticas", variacao: TIPO_FONTE.ACAO, x: 0.465, y: 0.57, bloqueada: global.fase_maxima < 1, acao: "Estatísticas"},
						{texto: "Guia", variacao: TIPO_FONTE.ACAO, x: 0.345, y: 0.72, acao: "Guia"},
					    {texto: "Ajustes", variacao: TIPO_FONTE.ACAO, x: 0.605, y: 0.52, acao: "Ajustes"},
					    {texto: "Créditos", variacao: TIPO_FONTE.ACAO, x: 0.19, y: 0.46, acao: "Créditos"},
						{texto: "Sair", variacao: TIPO_FONTE.ACAO, x: 0.88, y: 0.78, acao: "Sair"},
					)

				    show_debug_message("Progresso apagado.");
				break
				case "Continuar" :			
					global.compra = true
					room_goto(rm_fase)
					global.fase_atual = global.fase_maxima  
					
					scr_iniciar_fase(global.fase_atual)
					show_debug_message("exibir room de fase continuada de onde parou (save) no estado compra");
				break
				case "Fases" :
					show_debug_message("exibir room de fases");
					room_goto(rm_fases)
					global.estado_atual_jogo = ESTADO_JOGO.MENU_FASES
				break
				case "Estatísticas" :
					//verificar se esta tudo certo
					ds_list_clear(info_menu_estatisticas)
					room_goto(rm_estatisticas)
					global.estado_atual_jogo = ESTADO_JOGO.MENU_ESTATISTICAS
				break
				case "Ajustes" :
					room_goto(rm_ajustes)
					global.estado_atual_jogo = ESTADO_JOGO.MENU_AJUSTES
					show_debug_message("exibir room de ajustes");
				break
				case "Guia":
					global.estado_atual_jogo = ESTADO_JOGO.MENU_GUIA;
					room_goto(rm_guia);
				break;
				case "Créditos":
					global.digitado = "";
					global.alvo = noone;
					ds_list_clear(global.palavras_validas);
					global.estado_atual_jogo = ESTADO_JOGO.MENU_CREDITOS;
					room_goto(rm_creditos);
					show_debug_message("exibir room de creditos");
				break;
				case "Sair" :
					//salvar jogo
					game_end();
				break
			}
		break
		
		case ESTADO_JOGO.MENU_FASES:
			 // 🔹 PRIMEIRO: detectar clique
			for (var i = 0; i < ds_list_size(info_menu_fases); i++) {
			    var item = info_menu_fases[| i];

			    if (variable_struct_exists(item, "acao") && item.acao == alvo) {

			        // 👉 VOLTAR
			        if (item.acao == "Voltar") {
			            room_goto(rm_menu);
			            global.estado_atual_jogo = ESTADO_JOGO.MENU;
						acao_vinculada = noone
			            break;
			        }

			        // 👉 ENTER
			        if (item.acao == "enter" && item.visivel) {
						global.compra = true
						room_goto(rm_fase)
						global.fase_atual = real(acao_vinculada) - 1
					};

			        // 👉 FASE
			        acao_vinculada = item.acao;
					if(item.acao == "Bônus") acao_vinculada = 11
					show_debug_message("vinculou fase? " + string(acao_vinculada))

			        // mostrar botão enter
			        var enter = menu_encontrar_por_acao(info_menu_fases, "enter");
					if (enter != noone) enter.visivel = true;

			        break;
			    }
			}		
		break
		
		case ESTADO_JOGO.MENU_AJUSTES:
			 // 🔹 PRIMEIRO: detectar clique
			for (var i = 0; i < ds_list_size(info_menu_ajustes); i++) {
			    var item = info_menu_ajustes[| i];

			    if (variable_struct_exists(item, "acao") && item.acao == alvo) {

			        // 👉 VOLTAR
			        if (item.acao == "Voltar") {
						global.fonte = fonte_usar 
						global.volume_geral = vol_geral 
						global.volume_musica = vol_msc 
						global.volume_sfx = vol_sfx
						
						fase_desejada = noone
						global.estado_atual_jogo = ESTADO_JOGO.MENU
			            room_goto(rm_menu);
			            break;
			        }
					
			        // 👉 ENTER
			        if (item.acao == "enter" && item.visivel){
						fonte_usar = global.fonte
						vol_geral = global.volume_geral
						vol_msc = global.volume_musica
						vol_sfx = global.volume_sfx
						
						setaDireita.visivel = false
						setaEsquerda.visivel = false
						item.visivel = false
						acao_vinculada = noone
						
						ini_open("ajustes.sav")
						ini_write_string("Config", "fonte", font_get_name(global.fonte))
						ini_write_real("Config", "volume_geral", global.volume_geral)
						ini_write_real("Config", "volume_musica", global.volume_musica)
						ini_write_real("Config", "volume_sfx", global.volume_sfx)
						ini_close()
						
						break
					};

			        if(alvo == "geral" || alvo == "Música" || alvo == "SFX"){
						acao_vinculada = alvo
					}

			        // mostrar botão enter
			        var enter = menu_encontrar_por_acao(info_menu_ajustes, "enter");
					if (enter != noone) enter.visivel = true;
					
					//logica pra aumentar ou diminuir os volumes (10 em 10)
					if(acao_vinculada == "geral"){
						setaEsquerda.x = 0.58
						setaEsquerda.y = 0.48
						setaEsquerda.visivel = true
						setaDireita.x = 0.52
						setaDireita.y = 0.48
						setaDireita.visivel = true
					}
					
					if(acao_vinculada == "Música"){
						setaEsquerda.x = 0.58
						setaEsquerda.y = 0.53
						setaEsquerda.visivel = true
						setaDireita.x = 0.52
						setaDireita.y = 0.53
						setaDireita.visivel = true
					}
					
					if(acao_vinculada == "SFX"){
						setaEsquerda.x = 0.58
						setaEsquerda.y = 0.58
						setaEsquerda.visivel = true
						setaDireita.x = 0.52
						setaDireita.y = 0.58
						setaDireita.visivel = true
					}
					
					
					if (alvo == "direita") {
						var aux;
                        switch(acao_vinculada){
                            case "geral":
                                global.volume_geral = clamp(global.volume_geral + 10, 0, 100);
								aux = menu_encontrar_por_acao(info_menu_ajustes, "valorGeral");
								if (aux != noone) aux.texto = string(global.volume_geral);
                            break;

                            case "Música":
                                global.volume_musica = clamp(global.volume_musica + 10, 0, 100);
								aux = menu_encontrar_por_acao(info_menu_ajustes, "valorMusica");
								if (aux != noone) aux.texto = string(global.volume_musica);
                            break;

                            case "SFX":
                                global.volume_sfx = clamp(global.volume_sfx + 10, 0, 100);
								aux = menu_encontrar_por_acao(info_menu_ajustes, "valorSfx");
								if (aux != noone) aux.texto = string(global.volume_sfx);
                            break;
                        }
                    }

                    // ⬅️ ESQUERDA
                    if (alvo == "esquerda") {
						var aux;
                        switch(acao_vinculada){
                            case "geral":
                                global.volume_geral = clamp(global.volume_geral - 10, 0, 100);
                                aux = menu_encontrar_por_acao(info_menu_ajustes, "valorGeral");
								if (aux != noone) aux.texto = string(global.volume_geral);
                            break;

                            case "Música":
                                global.volume_musica = clamp(global.volume_musica - 10, 0, 100);
                                aux = menu_encontrar_por_acao(info_menu_ajustes, "valorMusica");
								if (aux != noone) aux.texto = string(global.volume_musica);
                            break;

                            case "SFX":
                                global.volume_sfx = clamp(global.volume_sfx - 10, 0, 100);
                                aux = menu_encontrar_por_acao(info_menu_ajustes, "valorSfx");
								if (aux != noone) aux.texto = string(global.volume_sfx);
                            break;
                        }
                    }

		            if (obj_geral.audio_id != noone && audio_is_playing(obj_geral.audio_id))
					{
					    var vol_final = (global.volume_geral / 100)
					                  * (global.volume_musica / 100);

					    audio_sound_gain(obj_geral.audio_id, vol_final, 100);
					}
					
					if (item.acao == "principal")
					{
						global.fonte = fnt_primaria;
						show_debug_message(string(global.fonte));

						item.bloqueada = true;

						var sec = menu_encontrar_por_acao(info_menu_ajustes, "secundária");
						if (sec != noone)
						    sec.bloqueada = false;
					}

				    if (item.acao == "secundária")
					{
					    global.fonte = fnt_secundaria;
					    show_debug_message(string(global.fonte));

					    item.bloqueada = true;

					    var pri = menu_encontrar_por_acao(info_menu_ajustes, "principal");
					    if (pri != noone)
					        pri.bloqueada = false;
					}

			        break;
			    }
			}		
		break
		case ESTADO_JOGO.MENU_ESTATISTICAS:
			// 👉 VOLTAR
			if (alvo == "Voltar") {
			    room_goto(rm_menu);
			    global.estado_atual_jogo = ESTADO_JOGO.MENU;
			    break;
			}
		break;
		case ESTADO_JOGO.MENU_GUIA:
			switch(alvo){
				case "Menu":
					global.estado_atual_jogo = ESTADO_JOGO.MENU
					room_goto(rm_menu)
				break
				case "Voltar":
					popular_guia(menu_guia)
					ds_list_clear(info_menu_guia_conteudo)
				break
				case "Personagens":
					popular_guia(menu_guia_personagens)
					ds_list_clear(info_menu_guia_conteudo)
				break
				case "Itens":
					popular_guia(menu_guia_itens)
					ds_list_clear(info_menu_guia_conteudo)
				break
			}
			
			// Se não for nenhuma das opções acima, procura pelo conteúdo da ação
			if (alvo != "Menu" && alvo != "Voltar" && alvo != "Personagens" && alvo != "Itens") {
		
				ds_list_clear(info_menu_guia_conteudo)
		
				// 1. Procura o título correspondente à ação em menu_guia
				var titulo = undefined;
		
				for (var i = 0; i < array_length(menu_guia); i++) {
					var item = menu_guia[i];
			
					if (variable_struct_exists(item, "acao")) {
						if (item.acao == alvo) {
							titulo = item.texto;
							break;
						}
					}
				}
		
				// 2. Procura a ação dentro de menu_guia_conteudo
				if (variable_struct_exists(menu_guia_conteudo, alvo)) {
			
					var categoria = variable_struct_get(menu_guia_conteudo, alvo);
					
					// 3. Adiciona o título
					if (titulo != undefined) {
						ds_list_add(info_menu_guia_conteudo, {
							texto: titulo,
							y: 0.14,
							x: 0.72,
							variacao: TIPO_FONTE.TITULO
						});
					}
			
					var campos = variable_struct_get_names(categoria);

					for (var i = 0; i < array_length(campos); i++)
					{
						var nome_campo = campos[i];
						var valor = variable_struct_get(categoria, nome_campo);

						ds_list_add(info_menu_guia_conteudo, {
						    campo: nome_campo,
						    valor: valor
						});
					}

				}
			}

		break;
		
		case ESTADO_JOGO.MENU_CREDITOS:
		    if (alvo == "enter")
		    {
		        global.digitado = "";
		        global.alvo = noone;
		        ds_list_clear(global.palavras_validas);

		        acao_vinculada = noone;

		        global.estado_atual_jogo = ESTADO_JOGO.MENU;
		        room_goto(rm_menu);
		    }

		break;
	}
}

if (keyboard_check_pressed(vk_enter)) {
    menu_ir_para("enter");
}

if (keyboard_check_pressed(vk_left)) {
    menu_ir_para("esquerda");
}

if (keyboard_check_pressed(vk_right)) {
    menu_ir_para("direita");
}

function menu_encontrar_por_acao(lista, acao)
{
    for (var i = 0; i < ds_list_size(lista); i++)
    {
        var item = lista[| i];

        if (variable_struct_exists(item, "acao") && item.acao == acao)
            return item;
    }

    return noone;
}

function popular_guia(lista){
	ds_list_clear(info_menu_guia)
	
	var y_item = 0.14;
	var incremento_y = 0.045;

	for (var i = 0; i < array_length(lista); i++)
	{
	    var item = lista[i];

	    var x_item = (item.variacao == TIPO_FONTE.TITULO)
	        ? 0.30
	        : 0.13;

	    var align = (item.variacao == TIPO_FONTE.TITULO)
	        ? fa_center
	        : fa_left;
			
		x_item = variable_struct_exists(item, "x") ? item.x : x_item
		y_item = variable_struct_exists(item, "y") ? item.y : y_item

	    ds_list_add(info_menu_guia, {
	        texto: item.texto,
	        variacao: item.variacao,
	        acao: variable_struct_exists(item, "acao") ? item.acao : "",
	        x: x_item,
	        y: y_item,
	        align: align,
			color: c_black
	    });

	    y_item += incremento_y;
	}
}

if(global.estado_atual_jogo == ESTADO_JOGO.MENU_ESTATISTICAS && ds_list_size(info_menu_estatisticas) == 0){
	popular_menu_estatisticas()
}

function popular_menu_estatisticas() {

	info_menu_estatisticas = ds_list_create();

	// Carrega estatísticas salvas das 11 fases
	var _estatisticas = scr_load_estatisticas();

	for (var i = 0; i < 11; i++) {

		var _linha = i < 6 ? 0 : 1;
		var _coluna = i < 6 ? i : i - 6;

		var _x = [0.14, 0.29, 0.43, 0.575, 0.72, 0.87][_coluna];
		var _y = _linha == 0 ? 0.14 : 0.49;

		var _x_texto = _x - 0.06;
		var _y_dados = _linha == 0 ? 0.24 : 0.64;
		var _y_palavras = _linha == 0 ? 0.32 : 0.71;

		var _nome = i == 10 ? "Fase Bônus" : "Fase " + string_format(i + 1, 2, 0);

		var _bloqueada = global.fase_maxima == noone || i > global.fase_maxima;

		// Dados carregados da fase
		var _dados = _estatisticas[i];

		var _completa = _dados.fase_completa;

		// Objetivo e mana conseguida
		var _mana_objetivo = global.fases[i].mana_objetivo;
		var _mana_pego = _dados.mana_pego;

		// Título da fase
		ds_list_add(info_menu_estatisticas, {
			texto: _nome,
			x: _x,
			y: _y,
			variacao: TIPO_FONTE.TITULO,
			color: c_black,
			bloqueada: _bloqueada
		});

		// Informações da fase
		if (!_bloqueada) {

			if (_completa) {

				ds_list_add(info_menu_estatisticas,

					// Mana
					{
						texto: "",
						x: _x,
						y: _y + 0.07,
						desenho: "obj_mana",
						mana_pego: _mana_pego,
						mana_objetivo: _mana_objetivo,
						variacao: TIPO_FONTE.TITULO,
						color: c_black
					},

					// WPM
					{
						texto: "WPM: " + string(_dados.wpm),
						x: _x_texto,
						y: _y_dados,
						variacao: TIPO_FONTE.SUBTITULO,
						color: c_black,
						align: fa_left
					},

					// Precisão
					{
						texto: "Precisão: " + string(_dados.precisao) + "%",
						x: _x_texto,
						y: _y_dados + 0.035,
						variacao: TIPO_FONTE.SUBTITULO,
						color: c_black,
						align: fa_left
					},

					// Palavras
					{
						texto: "Palavras",
						x: _x,
						y: _y_palavras,
						variacao: TIPO_FONTE.TITULO,
						color: c_black
					},

					// Completas
					{
						texto: "Completas: " + string(_dados.palavras_completadas),
						x: _x_texto,
						y: _y_palavras + 0.04,
						variacao: TIPO_FONTE.SUBTITULO,
						color: c_black,
						align: fa_left
					},

					// Erradas
					{
						texto: "Erradas: " + string(_dados.palavras_erradas),
						x: _x_texto,
						y: _y_palavras + 0.075,
						variacao: TIPO_FONTE.SUBTITULO,
						color: c_black,
						align: fa_left
					}
				);

			} else {

				ds_list_add(info_menu_estatisticas, {
					texto: "Fase não completa",
					x: _x,
					y: _y + 0.13,
					variacao: TIPO_FONTE.SUBTITULO,
					color: c_black
				});
			}
		} else {

			ds_list_add(info_menu_estatisticas, {
				texto: "Fase não completa",
				x: _x,
				y: _y + 0.13,
				variacao: TIPO_FONTE.SUBTITULO,
				color: c_black
			});
		}
	}

	// =========================================
    // RESULTADO GERAL
    // =========================================

    var _resultado = scr_calcular_resultado_estatisticas(_estatisticas);

    // Título
    ds_list_add(info_menu_estatisticas, {
        texto: "RESULTADO",
        x: 0.87,
        y: 0.49,
        variacao: TIPO_FONTE.TITULO,
        color: c_black
    });

    if (_resultado.disponivel)
    {
        var _wpm = _resultado.delta_wpm;
        var _precisao = _resultado.delta_precisao;

        var _sinal_wpm = _wpm > 0 ? "+" : "";
        var _sinal_precisao = _precisao > 0 ? "+" : "";

        ds_list_add(info_menu_estatisticas,

            {
                texto: _resultado.resultado,
                x: 0.87,
                y: 0.56,
                variacao: TIPO_FONTE.SUBTITULO,
                color: c_black
            },

            {
                texto: "WPM: " + _sinal_wpm + string_format(_wpm, 1, 1),
                x: 0.87,
                y: 0.61,
                variacao: TIPO_FONTE.SUBTITULO,
                color: c_black
            },

            {
                texto: "Precisão: " + _sinal_precisao + string_format(_precisao, 1, 1) + "pp",
                x: 0.87,
                y: 0.65,
                variacao: TIPO_FONTE.SUBTITULO,
                color: c_black
            },

            {
                texto: "Fases: " + string(_resultado.fases),
                x: 0.87,
                y: 0.70,
                variacao: TIPO_FONTE.SUBTITULO,
                color: c_black
            }
        );
    }
    else
    {
        ds_list_add(info_menu_estatisticas, {
            texto: "Conclua mais fases",
            x: 0.87,
            y: 0.61,
            variacao: TIPO_FONTE.SUBTITULO,
            color: c_black
        });
    }

	// Voltar
	ds_list_add(info_menu_estatisticas, {
		texto: "Voltar",
		variacao: TIPO_FONTE.ACAO,
		x: 0.5,
		y: 0.84,
		acao: "Voltar"
	});
}


function scr_calcular_resultado_estatisticas(_estatisticas)
{
    var _wpm_inicio = 0;
    var _precisao_inicio = 0;

    var _wpm_recente = 0;
    var _precisao_recente = 0;

    var _fases_completas = [];

    // Somente as 10 fases normais.
    // A fase bônus fica de fora.
    for (var i = 0; i < 10; i++)
    {
        var _dados = _estatisticas[i];

        if (_dados.fase_completa)
        {
            array_push(_fases_completas, {
                wpm: _dados.wpm,
                precisao: _dados.precisao
            });
        }
    }

    var _total = array_length(_fases_completas);

    // Ainda não existe informação suficiente
    if (_total < 2)
    {
        return {
            disponivel: false,
            fases: _total
        };
    }

    // Divide as fases em dois grupos
    var _divisao = floor(_total / 2);

    var _wpm_antigo = 0;
    var _precisao_antiga = 0;

    var _wpm_novo = 0;
    var _precisao_nova = 0;

    // Grupo inicial
    for (var i = 0; i < _divisao; i++)
    {
        _wpm_antigo += _fases_completas[i].wpm;
        _precisao_antiga += _fases_completas[i].precisao;
    }

    // Grupo recente
    for (var i = _divisao; i < _total; i++)
    {
        _wpm_novo += _fases_completas[i].wpm;
        _precisao_nova += _fases_completas[i].precisao;
    }

    var _qtd_inicial = _divisao;
    var _qtd_recente = _total - _divisao;

    // Médias
    _wpm_inicio = _wpm_antigo / _qtd_inicial;
    _precisao_inicio = _precisao_antiga / _qtd_inicial;

    _wpm_recente = _wpm_novo / _qtd_recente;
    _precisao_recente = _precisao_nova / _qtd_recente;

    // Diferenças
    var _delta_wpm = _wpm_recente - _wpm_inicio;
    var _delta_precisao = _precisao_recente - _precisao_inicio;

    // Resultado geral
    var _resultado = "Desempenho estável";

    if (_delta_wpm > 0 && _delta_precisao >= 0)
    {
        _resultado = "Evolução positiva!";
    }
    else if (_delta_precisao > 0 && _delta_wpm >= 0)
    {
        _resultado = "Evolução positiva!";
    }
    else if (_delta_wpm < 0 && _delta_precisao < 0)
    {
        _resultado = "Continue tentando!";
    }
    else if (_delta_wpm != 0 || _delta_precisao != 0)
    {
        _resultado = "Evolução mista";
    }

    return {
        disponivel: true,

        fases: _total,

        wpm_inicio: _wpm_inicio,
        wpm_recente: _wpm_recente,

        precisao_inicio: _precisao_inicio,
        precisao_recente: _precisao_recente,

        delta_wpm: _delta_wpm,
        delta_precisao: _delta_precisao,

        resultado: _resultado
    };
}

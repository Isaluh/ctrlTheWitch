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
						{texto: "Continuar", variacao: TIPO_FONTE.ACAO, x: 0.733, y: 0.312, bloqueada: global.fase_maxima == noone || global.fase_maxima == 0, acao: "Continuar"},
						{texto: "Fases", variacao: TIPO_FONTE.ACAO, x: 0.34, y: 0.72, acao: "Fases"},
						{texto: "Ajustes", variacao: TIPO_FONTE.ACAO, x: 0.605, y: 0.52, acao: "Ajustes"},
						{texto: "Créditos", variacao: TIPO_FONTE.ACAO, x: 0.58, y: 0.76, acao: "Créditos"},
						{texto: "Sair", variacao: TIPO_FONTE.ACAO, x: 0.88, y: 0.78, acao: "Sair"}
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
				case "Ajustes" :
					room_goto(rm_ajustes)
					global.estado_atual_jogo = ESTADO_JOGO.MENU_AJUSTES
					show_debug_message("exibir room de ajustes");
				break
				case "Guia":
					global.digitado = "";
					global.estado_atual_jogo = ESTADO_JOGO.MENU_GUIA;
					room_goto(rm_guia);
					show_debug_message("exibir guia");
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
						//global.estado_atual_jogo = ESTADO_JOGO.INICIO_FASE
						//global.fase_atual = real(acao_vinculada) - 1;
	
						//with(obj_fase_controller){
						//	fase = scr_descricao_inicio_fase(global.fase_atual)
						//	ds_list_clear(info_inicio_fase)
						//	ds_list_add(info_inicio_fase,
						//		{texto: fase.titulo, x: 0.5, y: 0.35, variacao: TIPO_FONTE.TITULO},
						//		{texto: "", desenho: "obj_mana", x: 0.5, y: 0.43},
						//		{texto: "", desenho: "obj_mana_cortados", x: 0.5, y: 0.49},
						//	    {texto: fase.descricao, x: 0.5, y: 0.55, variacao: TIPO_FONTE.SUBTITULO, align: fa_center},
						//	    {texto: "Menu", x: 0.616, y: 0.765,  variacao: TIPO_FONTE.ACAO, acao: "Menu"},
						//	    {texto: "Iniciar", x: 0.717, y: 0.765, variacao: TIPO_FONTE.ACAO, acao: "Iniciar"},
						//	)
						//}
						
						//room_goto(rm_fase)
						//scr_iniciar_fase(global.fase_atual)
						//show_debug_message(global.fase_atual)
						//var fase_inicio = scr_load_game(global.fase_atual)
						//global.estado_fase.mana_pego = fase_inicio.mana_pego
						//show_debug_message("INICIANDO FASE: " + string(acao_vinculada));
						
						//with (obj_interacao)
						//{
						//    atualizar_visibilidade_itens();
						//}
						
						global.compra = true
						room_goto(rm_fase)
						global.fase_atual = real(acao_vinculada) - 1
						scr_iniciar_fase(global.fase_atual)
						show_debug_message("exibir room de fase continuada de onde parou (save) no estado compra");
					};

			        // 👉 FASE
			        acao_vinculada = item.acao;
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
						
						global.estado_atual_jogo = ESTADO_JOGO.MENU;
						fase_desejada = noone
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

		            // 🔊 aplicar na hora
		            //audio_master_gain(global.volume_geral / 100);
		            //audio_group_set_gain(audio_group_music, global.volume_musica / 100, 0);
		            //audio_group_set_gain(audio_group_sfx, global.volume_sfx / 100, 0);
					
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
		case ESTADO_JOGO.MENU_GUIA:

    // =================================================
    // PRÓXIMO -> SEGUNDA ABA
    // =================================================
    if (alvo == "Próximo")
    {
        guia_pagina = 2;
        guia_submenu = 0;

        guia_titulo_atual = "";
        guia_conteudo_atual = "";

        global.digitado = "";

        break;
    }


    // =================================================
    // ANTERIOR -> PRIMEIRA ABA
    // =================================================
    if (alvo == "Anterior")
    {
        guia_pagina = 1;
        guia_submenu = 0;

        guia_titulo_atual = "";
        guia_conteudo_atual = "";

        global.digitado = "";

        break;
    }


    // =================================================
    // VOLTAR
    // =================================================
    if (alvo == "Voltar")
    {
        // Está dentro de algum submenu da segunda aba
        if (guia_pagina == 2 && guia_submenu != 0)
        {
            guia_submenu = 0;

            guia_titulo_atual = "";
            guia_conteudo_atual = "";

            global.digitado = "";
            global.alvo = noone;

            ds_list_clear(global.palavras_validas);

            break;
        }

        // Está na primeira aba -> volta ao menu principal
        if (guia_pagina == 1)
        {
            global.digitado = "";
            global.alvo = noone;

            ds_list_clear(global.palavras_validas);

            guia_titulo_atual = "";
            guia_conteudo_atual = "";

            guia_pagina = 1;
            guia_submenu = 0;

            global.estado_atual_jogo = ESTADO_JOGO.MENU;

            room_goto(rm_menu);

            break;
        }
    }


    // =================================================
// CATEGORIAS DA SEGUNDA ABA
// =================================================

if (guia_pagina == 2 && guia_submenu == 0)
{
    // Personagens
    if (alvo == "Personagens")
    {
        guia_submenu = 1;

        guia_titulo_atual = "";
        guia_conteudo_atual = "";

        global.digitado = "";

        break;
    }


    // Personagens especiais
    if (alvo == "especiais")
    {
        guia_submenu = 2;

        guia_titulo_atual = "";
        guia_conteudo_atual = "";

        global.digitado = "";

        break;
    }


    // Itens comuns
    if (alvo == "Itens")
{
    guia_submenu = 0;

    guia_titulo_atual = "Itens";

    guia_conteudo_atual =
        "Cinzas de fênix\n\n" +
        "Escamas de dragão\n\n" +
        "Frasco de vidro\n\n" +
        "Grimório\n\n" +
        "Lágrima de fada\n\n" +
        "Raiz de mandrágora\n\n" +
        "Runas gravadas em pedra\n\n" +
        "Vela ritualística";

    global.digitado = "";

    break;
}


    // Itens minigame
    if (alvo == "minigame")
    {
        guia_submenu = 4;

        guia_titulo_atual = "";
        guia_conteudo_atual = "";

        global.digitado = "";

        break;
    }
}


    var lista_guia_atual;

    if (guia_pagina == 1)
    {
        lista_guia_atual = info_menu_guia_1;
    }
    else
    {
        switch (guia_submenu)
        {
            case 0:
                lista_guia_atual = info_menu_guia_2;
            break;

            case 1:
                lista_guia_atual = info_guia_personagens;
            break;

            case 2:
                lista_guia_atual = info_guia_personagens_especiais;
            break;

            case 3:
                lista_guia_atual = info_guia_itens;
            break;

            case 4:
                lista_guia_atual = info_guia_itens_especiais;
            break;
        }
    }


    for (var i = 0; i < ds_list_size(lista_guia_atual); i++)
    {
        var item = lista_guia_atual[| i];

        if (variable_struct_exists(item, "conteudo") &&
            variable_struct_exists(item, "acao"))
        {
            if (item.acao == alvo)
            {
                guia_titulo_atual = item.texto;
                guia_conteudo_atual = item.conteudo;

                global.digitado = "";

                break;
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
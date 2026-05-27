function menu_ir_para(alvo){
	show_debug_message("dentro de menu ir para " + string(alvo))
	switch(global.estado_atual_jogo){
		case ESTADO_JOGO.MENU:
			switch (alvo){
				case "Novo" :
					if(global.fase_maxima > 0){
						show_debug_message("Deseja apagar e começar tudo dnv?")
					}
					global.estado_atual_jogo = ESTADO_JOGO.INICIO_FASE
					room_goto(rm_fase)
					scr_iniciar_fase(global.fase_atual)
					show_debug_message("exibir room de fase (model de reiniciar o progresso)");
				break
				case "Continuar" :
					show_debug_message("exibir room de fase continuada de onde parou (save)");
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
				case "Créditos" :
					show_debug_message("exibir room de creditos");
				break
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
						show_debug_message("INICIANDO FASE: " + string(acao_vinculada));
					};

			        // 👉 FASE
			        acao_vinculada = item.acao;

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
						setaEsquerda.y = 0.41
						setaEsquerda.visivel = true
						setaDireita.x = 0.52
						setaDireita.y = 0.41
						setaDireita.visivel = true
					}
					
					if(acao_vinculada == "Música"){
						setaEsquerda.x = 0.58
						setaEsquerda.y = 0.46
						setaEsquerda.visivel = true
						setaDireita.x = 0.52
						setaDireita.y = 0.46
						setaDireita.visivel = true
					}
					
					if(acao_vinculada == "SFX"){
						setaEsquerda.x = 0.58
						setaEsquerda.y = 0.51
						setaEsquerda.visivel = true
						setaDireita.x = 0.52
						setaDireita.y = 0.51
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
						global.fonte = fnt_witch;
						show_debug_message(string(global.fonte));

						item.bloqueada = true;

						var sec = menu_encontrar_por_acao(info_menu_ajustes, "secundária");
						if (sec != noone)
						    sec.bloqueada = false;
					}

				    if (item.acao == "secundária")
					{
					    global.fonte = fnt_textos;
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
            return item; // 👈 retorna o ITEM, não o índice
    }

    return noone;
}
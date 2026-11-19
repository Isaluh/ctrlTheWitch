caps_ativo = (caps_lock_ativo() == 1);

var tecla = keyboard_lastchar;

if (tecla == "")
{
    exit;
}

keyboard_lastchar = "";

if(global.estado_atual_jogo == ESTADO_JOGO.FASE && keyboard_check_pressed(vk_escape)){
	global.digitado = "";
	global.estado_atual_jogo = ESTADO_JOGO.PAUSE
}

// Apagar (backspace)
if (keyboard_check_pressed(vk_backspace))
{
    global.digitado = "";
    global.alvo = noone;
	ds_list_clear(global.palavras_validas);
	stats.iniciou = false;
	//show_debug_message("RESET"); 
    exit;
}

if (tecla != " " && tecla != "\n")
{
	if (!audio_is_playing(snd_digitacao))
	{	
	    audio_play_sound(snd_digitacao, 1, false);
	}
}

function limpar_digitacao()
{
    global.digitado = "";
    global.alvo = noone;

    ds_list_clear(global.palavras_validas);

    stats.iniciou = false;
}

// se nao tiver global.alvo procura as validas
if (global.alvo == noone)
{
    var tentativa = global.digitado + tecla;

    // lista temporária
    var lista_teste = ds_list_create();

    switch (global.estado_atual_jogo) {
        case ESTADO_JOGO.MENU:
            with (obj_menu)
	        {	
				if(apagar_progresso == true){
					//show_debug_message("em apagar progresso aberto")
					passar_por_lista(info_jogo_progresso, tentativa, lista_teste)
				}
				else{
					passar_por_lista(info_menu, tentativa, lista_teste)
				}
	        }
        break;
		
		case ESTADO_JOGO.MENU_FASES:
            with (obj_menu)
	        {		
				passar_por_lista(info_menu_fases, tentativa, lista_teste)
	        }
        break;
		
		case ESTADO_JOGO.MENU_AJUSTES:
            with (obj_menu)
	        {		
				passar_por_lista(info_menu_ajustes, tentativa, lista_teste)
	        }
        break;
		case ESTADO_JOGO.MENU_CREDITOS:
		    with (obj_menu)
			    {
			        passar_por_lista(
			            info_menu_creditos,
			            tentativa,
			            lista_teste
			        );
			    }
			break
		case ESTADO_JOGO.MENU_GUIA:
			with (obj_menu)
			{
			    passar_por_lista(info_menu_guia, tentativa, lista_teste)
			}
		break;
		
		case ESTADO_JOGO.MENU_ESTATISTICAS:
			with (obj_menu)
			{
			    passar_por_lista(info_menu_estatisticas, tentativa, lista_teste)
			}
		break;

        case ESTADO_JOGO.INICIO_FASE:
            with (obj_fase_controller)
	        {
				passar_por_lista(info_inicio_fase, tentativa, lista_teste)
	        }
            break;

        case ESTADO_JOGO.FASE:
			ds_list_clear(global.palavras_validas);
			with (obj_interacao)
		    {
				if(tipo_interacao == TIPO_INTERACAO.ITEM){
					if (string_copy(palavra.texto, 1, string_length(tentativa)) == tentativa)
			        {
						//show_debug_message("entrou interacao: " + string(palavra.texto))
						if (!completo && !palavra.bloqueada)
				        {
				            ds_list_add(lista_teste, id);
				        }
					}
				}
		    }
			
            with (obj_parada)
		    {
				//show_debug_message(palavra.texto)
				//show_debug_message(tentativa)
		        if (string_copy(palavra.texto, 1, string_length(tentativa)) == tentativa)
		        {
					//show_debug_message("entrou parada: " + string(palavra.texto))
					if (!completo && !palavra.bloqueada)
			        {
			            ds_list_add(lista_teste, id);
			        }
		        }
		    }
			
			if(instance_exists(obj_morcego)) {
				with (obj_morcego)
			    {
					//show_debug_message(palavra.texto)
					//show_debug_message(tentativa)
			        if (string_copy(palavra.texto, 1, string_length(tentativa)) == tentativa)
			        {
						//show_debug_message("entrou parada: " + string(palavra.texto))
						if (!completo && !palavra.bloqueada)
				        {
				            ds_list_add(lista_teste, id);
				        }
			        }
			    }
			}
            break;

        case ESTADO_JOGO.MINIGAME:
			//so tem 1
			passar_por_lista(global.info_minigame, tentativa, lista_teste)
            break;

        case ESTADO_JOGO.PAUSE:
            with (obj_fase_controller)
	        {
				passar_por_lista(info_pause_fase, tentativa, lista_teste)
			}
            break;

        case ESTADO_JOGO.FIM_FASE:
             with (obj_fase_controller)
	        {
				passar_por_lista(info_fim_fase, tentativa, lista_teste)
	        }
            break;

        case ESTADO_JOGO.COMPRA:
             with (obj_fase_controller)
	        {
				if(janela_melhoria == noone){
					//show_debug_message("em compra sem item")
					passar_por_lista(info_compra_fase, tentativa, lista_teste)
				}
				else{
					passar_por_lista(info_item_compra, tentativa, lista_teste)
				}
	        }
            break;
	   }
		

    // nenhuma palavra bate → ignora tecla
    if (ds_list_size(lista_teste) == 0)
    {
		scr_tocar_sfx(snd_digitacao_errada)
        ds_list_destroy(lista_teste);
        exit;
    }

    // se bate, usa a listagem de global.palavras_validas
    ds_list_clear(global.palavras_validas);
    ds_list_copy(global.palavras_validas, lista_teste);
    ds_list_destroy(lista_teste);

    // aceita a tecla
    global.digitado = tentativa;

    // só sobrou uma → ativa
    if (ds_list_size(global.palavras_validas) == 1)
    {
		
		//show_debug_message("SO UMA ATIVA")
	    global.alvo = global.palavras_validas[|0];
		
		if(global.estado_atual_jogo == ESTADO_JOGO.MENU_FASES){
			var p = global.alvo;
		    if (global.digitado == p)
		    {
		        with(obj_menu){menu_ir_para(p)}

		        global.digitado = "";
		        global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }	
		}
		
		if(global.estado_atual_jogo == ESTADO_JOGO.MINIGAME){
			var p = global.alvo;
		    if (global.digitado == p)
		    {
		        minigame_selecionado(p)

		        global.digitado = "";
		        global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }	
		}
    }
	
	exit
}

switch (global.estado_atual_jogo) {
    case ESTADO_JOGO.MENU:
		var p = global.alvo;

	    if (global.digitado == p)
	    {
	        with(obj_menu){menu_ir_para(p)}

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);
	        break;
	    }

	    var idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        // completou exatamente agora
	        if (global.digitado == p)
	        {
	            with(obj_menu){menu_ir_para(p)}

	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
	    }
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
		
		break;
	
	case ESTADO_JOGO.MENU_FASES:
		p = global.alvo;

	    if (global.digitado == p)
	    {
	        with(obj_menu){menu_ir_para(p)}

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);
	        break;
	    }

	    idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        // completou exatamente agora
	        if (global.digitado == p)
	        {
	            with(obj_menu){menu_ir_para(p)}

	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
	    }
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
		
		break;
	
	case ESTADO_JOGO.MENU_AJUSTES:
		p = global.alvo;

	    if (global.digitado == p)
	    {
	        with(obj_menu){menu_ir_para(p)}

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);
	        break;
	    }

	    idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        // completou exatamente agora
	        if (global.digitado == p)
	        {
	            with(obj_menu){menu_ir_para(p)}

	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
	    }
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
		
		break;

	case ESTADO_JOGO.MENU_CREDITOS:

	    p = global.alvo;

	    if (global.digitado == p)
	    {
	        with (obj_menu)
	        {
	            menu_ir_para(p);
	        }

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);

	        break;
	    }

	    idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        if (global.digitado == p)
	        {
	            with (obj_menu)
	            {
	                menu_ir_para(p);
	            }

	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
	    }
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
		
		break;
	
	case ESTADO_JOGO.MENU_GUIA:
	    p = global.alvo;

	    if (global.digitado == p)
	    {
	        with (obj_menu)
	        {
	            menu_ir_para(p);
	        }

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);
	        break;
	    }

	    idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        // Completou a palavra
	        if (global.digitado == p)
	        {
	            with (obj_menu)
	            {
	                menu_ir_para(p);
	            }

	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
	    }
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
		
		break;
		
	case ESTADO_JOGO.MENU_ESTATISTICAS:
		p = global.alvo;

	    if (global.digitado == p)
	    {
	        with(obj_menu){menu_ir_para(p)}

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);
	        break;
	    }

	    idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        // completou exatamente agora
	        if (global.digitado == p)
	        {
	            with(obj_menu){menu_ir_para(p)}

	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
	    }
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
		
		break;
	
    case ESTADO_JOGO.INICIO_FASE:
		p = global.alvo;

	    if (global.digitado == p)
	    {
	        with(obj_menu){menu_ir_para(p)}

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);
	        break;
	    }

	    idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        // completou exatamente agora
	        if (global.digitado == p)
	        {
	            with(obj_fase_controller){fase_ir_para(p)}
	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
	    }
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
        break;

    case ESTADO_JOGO.FASE:
		if (global.alvo != noone && global.alvo.palavra.bloqueada)
	    {
	        global.digitado = "";
		    global.alvo = noone;
			ds_list_clear(global.palavras_validas);
			stats.iniciou = false;
		    exit;
	    }
	
        p = global.alvo.palavra.texto;
		
		//TESTAR
		if (global.digitado == p)
	    {
	        scr_tocar_sfx(snd_digitacao_certa)
				
			//show_debug_message("foi completo!")
			global.alvo.completo = true
			if(variable_struct_exists(global.alvo, "tipo_interacao") && global.alvo.tipo_interacao = TIPO_INTERACAO.ITEM){
				scr_devolver_palavra(global.alvo.palavra.texto);
				global.alvo.palavra.texto = scr_pegar_palavra();
			}else{
				global.alvo.palavra.bloqueada = true
			}
			//show_debug_message("alvo: " + string(global.alvo))
			if(variable_struct_exists(global.alvo, "sprite") && global.alvo.sprite == spr_morcego){
				with(obj_morcego){
					matou()
				}
			}
			global.estado_fase.palavras_completadas += 1;
			global.digitado = ""
			global.alvo = noone;
		    ds_list_clear(global.palavras_validas);
	        break;
	    }
		
		idx = string_length(global.digitado) + 1;

		if (string_char_at(p, idx) == tecla)
		{
			if (!stats.iniciou)
			{
			    stats.iniciou = true;
			    stats.tempo_inicio = current_time;
			}

			// tecla correta
			stats.teclas_corretas += 1;
			stats.total_teclas += 1;
			stats.caracteres_corretos += 1;
			
		    global.digitado += tecla;

		    // completou
		    if (idx == string_length(p))
		    {
				var chars = string_length(p);

				// ignora palavras pequenas
				if (chars >= 4)
				{
				    var tempo_ms =
				        current_time - stats.tempo_inicio;

				    var tempo_seg = tempo_ms / 1000;

				    tempo_seg = max(tempo_seg, 0.1);

				    var wpm_palavra =
				        ((chars / 5) / tempo_seg) * 60;

				    ds_list_add(
				        stats.wpms,
				        wpm_palavra
				    );

				    //show_debug_message(
				    //    "WPM palavra: "
				    //    + string(round(wpm_palavra))
				    //);
				}

				// encerra medição
				stats.iniciou = false;
				
				scr_tocar_sfx(snd_digitacao_certa)
				
				//show_debug_message("foi completo!")
				global.alvo.completo = true
				if(variable_struct_exists(global.alvo, "tipo_interacao") && global.alvo.tipo_interacao = TIPO_INTERACAO.ITEM){
					scr_devolver_palavra(global.alvo.palavra.texto);
					global.alvo.palavra.texto = scr_pegar_palavra();
				}else{
					global.alvo.palavra.bloqueada = true
				}
				//show_debug_message("alvo: " + string(global.alvo))
				if(variable_struct_exists(global.alvo, "sprite") && global.alvo.sprite == spr_morcego){
					with(obj_morcego){
						matou()
					}
				}
				global.estado_fase.palavras_completadas += 1;
				global.digitado = ""
				global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }
		}
		else
		{
			scr_tocar_sfx(snd_digitacao_errada)
			//show_debug_message("entrou na errada")
		    if (!stats.iniciou)
			{
			    stats.iniciou = true;
			    stats.tempo_inicio = current_time;
			}

			// só registra erro UMA vez por palavra
			if (ds_list_find_index(global.palavras.erradas, p) == -1)
			{
			    ds_list_add(global.palavras.erradas, p);
			}
			
			stats.teclas_erradas += 1;
			stats.total_teclas += 1;
				
			global.estado_fase.palavras_erradas += 1;

		    // ignora letra
		}
        break;

    case ESTADO_JOGO.MINIGAME:
        p = global.alvo;
	
	    if (global.digitado == p)
	    {
	        minigame_selecionado(p)

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);
	        break;
	    }

	    idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        // completou exatamente agora
	        if (global.digitado == p)
	        {
	            minigame_selecionado(p)
	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
		}
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
	    
        break;

    case ESTADO_JOGO.PAUSE:
		p = global.alvo;

	    if (global.digitado == p)
	    {
	        with(obj_menu){menu_ir_para(p)}

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);
	        break;
	    }

	    idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        // completou exatamente agora
	        if (global.digitado == p)
	        {
	            with(obj_fase_controller){fase_ir_para(p)}
	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
	    }
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
        break;

    case ESTADO_JOGO.FIM_FASE:
		p = global.alvo;

	    if (global.digitado == p)
	    {
	        with(obj_menu){menu_ir_para(p)}

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);
	        break;
	    }

	    idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        // completou exatamente agora
	        if (global.digitado == p)
	        {
	            with(obj_fase_controller){fase_ir_para(p)}
	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
	    }
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
        break;

    case ESTADO_JOGO.COMPRA:
		p = global.alvo;

	    if (global.digitado == p)
	    {
	        with(obj_menu){menu_ir_para(p)}

	        global.digitado = "";
	        global.alvo = noone;
	        ds_list_clear(global.palavras_validas);
	        break;
	    }

	    idx = string_length(global.digitado) + 1;

	    if (string_char_at(p, idx) == tecla)
	    {
	        global.digitado += tecla;

	        // completou exatamente agora
	        if (global.digitado == p)
	        {
	            with(obj_fase_controller){add_melhoria(p)}
	            global.digitado = "";
	            global.alvo = noone;
	            ds_list_clear(global.palavras_validas);
	        }
	    }
		else{
			scr_tocar_sfx(snd_digitacao_errada)
		}
        break;
}
	
	
function passar_por_lista(lista, tentativa, lista_teste){
	ds_list_clear(global.palavras_validas);

	// Loop pelas opções de escrita (ds_list)
	for (var i = 0; i < ds_list_size(lista); i++)
	{
	    var item = lista[| i];
					
		if (variable_struct_exists(item, "acao")){
			// Se o que o jogador digitou bate com o começo da palavra
			if (string_copy(item.acao, 1, string_length(tentativa)) == tentativa)
		    {
				if(!variable_struct_exists(item, "bloqueada") || !item.bloqueada){
					//show_debug_message("achou o item: " + string(item.acao))
					ds_list_add(lista_teste, item.acao);
				}
		    }
		} 
	}
}

function minigame_selecionado(p){
	switch(global.minigame_atual){
		case noone:
			if (instance_exists(global.saco_ativo))
			{
				with (global.saco_ativo)
				{
				    opcoes(p);
				}
			}
		break
		case MINIGAME_TIPO.AMULETO:
			with(obj_amuleto){opcoes(p)}
		break
		case MINIGAME_TIPO.VARINHA:
			with(obj_varinha){opcoes(p)}
		break
		case MINIGAME_TIPO.FEITICO:
			with(obj_feitico){opcoes(p)}
		break
		case MINIGAME_TIPO.POCAO:
			with(obj_pocao){opcoes(p)}
		break
	}
}
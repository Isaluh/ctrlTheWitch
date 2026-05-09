//verificar oq posso fazer
if (keyboard_check_pressed(20)) {
    caps_ativo = !caps_ativo;
}

 // Pega a última tecla pressionada
var tecla = keyboard_lastchar;
if (tecla == "") exit;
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
	show_debug_message("RESET"); 
    exit;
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
				passar_por_lista(info_menu, tentativa, lista_teste)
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

        case ESTADO_JOGO.CUTSCENE:
            show_debug_message("CUTSCENE ativa");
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
						show_debug_message("entrou interacao: " + string(palavra.texto))
						if (!completo && !palavra.bloqueada)
				        {
				            ds_list_add(lista_teste, id);
				        }
					}
				}
		    }
			
            with (obj_parada)
		    {
				show_debug_message(palavra.texto)
				show_debug_message(tentativa)
		        if (string_copy(palavra.texto, 1, string_length(tentativa)) == tentativa)
		        {
					show_debug_message("entrou parada: " + string(palavra.texto))
					if (!completo && !palavra.bloqueada)
			        {
			            ds_list_add(lista_teste, id);
			        }
		        }
		    }
            break;

        case ESTADO_JOGO.MINIGAME:
            show_debug_message("MINIGAME ativo");
            break;

        case ESTADO_JOGO.PAUSE:
            with (obj_fase_controller)
	        {
	            //// Limpa a lista de palavras válidas antes de verificar
	            //ds_list_clear(global.palavras_validas);

	            //// Loop pelas opções de escrita (ds_list)
	            //var tamanho = ds_list_size(opcoes_pause_fase);
	            //for (var i = 0; i < tamanho; i++)
	            //{
	            //    var p = ds_list_find_value(opcoes_pause_fase, i);

	            //    // Se o que o jogador digitou bate com o começo da palavra
	            //    if (string_copy(p, 1, string_length(tentativa)) == tentativa)
	            //    {
	            //        ds_list_add(lista_teste, p);
	            //    }
	            //}
				passar_por_lista(info_pause_fase, tentativa, lista_teste)
			}
            break;

        case ESTADO_JOGO.FIM_FASE:
             with (obj_fase_controller)
	        {
	            //ds_list_clear(global.palavras_validas);

	            //// Loop pelas opções de escrita (ds_list)
	            //var lista = info_fim_fase;
	            //for (var i = 0; i < array_length(lista); i++)
	            //{
	            //    var item = lista[i];
					
				//	if (variable_struct_exists(item, "acao")){
				//		// Se o que o jogador digitou bate com o começo da palavra
				//		if (string_copy(item.acao, 1, string_length(tentativa)) == tentativa)
		        //        {
		        //            ds_list_add(lista_teste, item.acao);
		        //        }
				//	} 
	            //}
				
				passar_por_lista(info_fim_fase, tentativa, lista_teste)
	        }
            break;

        case ESTADO_JOGO.COMPRA:
            show_debug_message("COMPRA ativa");
            break;
	   }
		

    // nenhuma palavra bate → ignora tecla
    if (ds_list_size(lista_teste) == 0)
    {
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
        global.alvo = global.palavras_validas[| 0];
    }

    exit;
}

switch (global.estado_atual_jogo) {
    case ESTADO_JOGO.MENU:
		var p = global.alvo;
		var idx = string_length(global.digitado) + 1;

		if (string_char_at(p, idx) == tecla)
		{
		    global.digitado += tecla;

		    // completou
		    if (idx == string_length(p))
		    {
				with(obj_menu){menu_ir_para(p)}
		        global.digitado = "";
		        global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }
		}
    break;
	
	case ESTADO_JOGO.MENU_FASES:
		p = global.alvo;
		idx = string_length(global.digitado) + 1;

		if (string_char_at(p, idx) == tecla)
		{
		    global.digitado += tecla;

		    // completou
		    if (idx == string_length(p))
		    {
				with(obj_menu){menu_ir_para(p)}
		        global.digitado = "";
		        global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }
		}
    break;
	
	case ESTADO_JOGO.MENU_AJUSTES:
		p = global.alvo;
		idx = string_length(global.digitado) + 1;

		if (string_char_at(p, idx) == tecla)
		{
		    global.digitado += tecla;

		    // completou
		    if (idx == string_length(p))
		    {
				with(obj_menu){menu_ir_para(p)}
		        global.digitado = "";
		        global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }
		}
    break;

    case ESTADO_JOGO.CUTSCENE:
        show_debug_message("CUTSCENE ativa");
        break;

    case ESTADO_JOGO.INICIO_FASE:
        p = global.alvo;
		idx = string_length(global.digitado) + 1;

		if (string_char_at(p, idx) == tecla)
		{
		    global.digitado += tecla;

		    // completou
		    if (idx == string_length(p))
		    {
				with(obj_fase_controller){fase_ir_para(p)}
		        global.digitado = "";
		        global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }
		}
        break;

    case ESTADO_JOGO.FASE:
        p = global.alvo.palavra.texto;
		show_debug_message("palavra alvo: " + string(p))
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
				show_debug_message("foi completo!")
				global.alvo.completo = true
				global.estado_fase.palavras_completadas += 1;
				global.digitado = ""
				global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }
		}
		else
		{
		    if (!stats.iniciou)
			{
			    stats.iniciou = true;
			    stats.tempo_inicio = current_time;
			}
			stats.ultimo_input = current_time;

			// só registra erro UMA vez por palavra
			if (ds_list_find_index(global.palavras.erradas, p) == -1)
			{
			    ds_list_add(global.palavras.erradas, p);

			    stats.teclas_erradas += 1;
			    stats.total_teclas += 1;
				
				global.estado_fase.palavras_erradas += 1;
			}

		    // ignora letra
		}
        break;

    case ESTADO_JOGO.MINIGAME:
        show_debug_message("MINIGAME ativo");
        break;

    case ESTADO_JOGO.PAUSE:
        p = global.alvo;
		idx = string_length(global.digitado) + 1;

		if (string_char_at(p, idx) == tecla)
		{
		    global.digitado += tecla;

		    // completou
		    if (idx == string_length(p))
		    {
				with(obj_fase_controller){fase_ir_para(p)}
		        global.digitado = "";
		        global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }
		}
        break;

    case ESTADO_JOGO.FIM_FASE:
        p = global.alvo;
		idx = string_length(global.digitado) + 1;

		if (string_char_at(p, idx) == tecla)
		{
		    global.digitado += tecla;

		    // completou
		    if (idx == string_length(p))
		    {
				with(obj_fase_controller){fase_ir_para(p)}
		        global.digitado = "";
		        global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }
		}
        break;

    case ESTADO_JOGO.COMPRA:
        show_debug_message("COMPRA ativa");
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
					show_debug_message(item.acao)
					ds_list_add(lista_teste, item.acao);
				}
		    }
		} 
	}
}

if (stats.iniciou)
{
    // atualiza tempo ativo de digitação
    if (current_time - stats.ultimo_input < 2000)
    {
        stats.tempo_digitando += delta_time / 1000000;
    }

    // minutos de digitação REAL (não tempo da fase)
    var minutos = stats.tempo_digitando / 60;

    if (minutos > 0)
    {
        stats.wpm = (stats.caracteres_corretos / 5) / minutos;
    }
    else
    {
        stats.wpm = 0;
    }

    // precisão
    stats.precisao =
        (stats.teclas_corretas / max(1, stats.total_teclas)) * 100;

    // salva na fase
    global.estado_fase.wpm = round(stats.wpm);
    global.estado_fase.precisao = round(stats.precisao);
}
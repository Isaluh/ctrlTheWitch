 // Pega a última tecla pressionada
var tecla = keyboard_lastchar;
if (tecla == "") exit;
keyboard_lastchar = "";

if(keyboard_check_pressed(vk_escape)){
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
	            // Limpa a lista de palavras válidas antes de verificar
	            ds_list_clear(global.palavras_validas);

	            // Loop pelas opções de escrita (ds_list)
	            var tamanho = ds_list_size(opcoes_escrita);
	            for (var i = 0; i < tamanho; i++)
	            {
	                var p = ds_list_find_value(opcoes_escrita, i);

	                // Se o que o jogador digitou bate com o começo da palavra
	                if (string_copy(p, 1, string_length(tentativa)) == tentativa)
	                {
	                    ds_list_add(lista_teste, p);
	                }
	            }
	        }
        break;

        case ESTADO_JOGO.CUTSCENE:
            show_debug_message("CUTSCENE ativa");
            break;

        case ESTADO_JOGO.INICIO_FASE:
            with (obj_fase_controller)
	        {
	            // Limpa a lista de palavras válidas antes de verificar
	            ds_list_clear(global.palavras_validas);

	            // Loop pelas opções de escrita (ds_list)
	            var tamanho = ds_list_size(opcoes_inicio_fase);
	            for (var i = 0; i < tamanho; i++)
	            {
	                var p = ds_list_find_value(opcoes_inicio_fase, i);

	                // Se o que o jogador digitou bate com o começo da palavra
	                if (string_copy(p, 1, string_length(tentativa)) == tentativa)
	                {
	                    ds_list_add(lista_teste, p);
	                }
	            }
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
	            // Limpa a lista de palavras válidas antes de verificar
	            ds_list_clear(global.palavras_validas);

	            // Loop pelas opções de escrita (ds_list)
	            var tamanho = ds_list_size(opcoes_pause_fase);
	            for (var i = 0; i < tamanho; i++)
	            {
	                var p = ds_list_find_value(opcoes_pause_fase, i);

	                // Se o que o jogador digitou bate com o começo da palavra
	                if (string_copy(p, 1, string_length(tentativa)) == tentativa)
	                {
	                    ds_list_add(lista_teste, p);
	                }
	            }
	        }
            break;

        case ESTADO_JOGO.FIM_FASE:
             with (obj_fase_controller)
	        {
	            // Limpa a lista de palavras válidas antes de verificar
	            ds_list_clear(global.palavras_validas);

	            // Loop pelas opções de escrita (ds_list)
	            var tamanho = ds_list_size(opcoes_fim_fase);
	            for (var i = 0; i < tamanho; i++)
	            {
	                var p = ds_list_find_value(opcoes_fim_fase, i);

	                // Se o que o jogador digitou bate com o começo da palavra
	                if (string_copy(p, 1, string_length(tentativa)) == tentativa)
	                {
	                    ds_list_add(lista_teste, p);
	                }
	            }
	        }
            break;

        case ESTADO_JOGO.COMPRA:
            show_debug_message("COMPRA ativa");
            break;
	   }
		

	////verifica se tem o global.digitado no inicio de alguma palavra
    //with (obj_interacao)
    //{
    //    if (string_copy(palavra_final, 1, string_length(tentativa)) == tentativa)
    //    {
	//		ds_list_add(lista_teste, id);
	//		//VERIFICAR SE ISSO FUNCIONA
	//		//if (!completo && item_data.palavra.visivel && !item_data.palavra.bloqueada)
	//        //{
	//        //    ds_list_add(lista_teste, id);
	//        //}
    //    }
    //}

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
		    global.digitado += tecla;

		    // completou
		    if (idx == string_length(p))
		    {
				show_debug_message("foi completo!")
				global.alvo.completo = true
				global.digitado = ""
				global.alvo = noone;
		        ds_list_clear(global.palavras_validas);
		    }
		}
		else
		{
		    // erro com palavra ativa
		    if (ds_list_find_index(global.palavras.erradas, p) == -1)
		    {
		        ds_list_add(global.palavras.erradas, p);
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
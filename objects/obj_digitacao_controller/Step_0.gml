// Pega a última tecla pressionada
var tecla = keyboard_lastchar;
if (tecla == "") exit;
keyboard_lastchar = "";

// Apagar (backspace)
if (keyboard_check_pressed(vk_backspace))
{
    digitado = "";
    alvo = noone;
	ds_list_clear(palavras_validas);
	show_debug_message("RESET"); 
    exit;
}


// se nao tiver alvo procura as validas
if (alvo == noone)
{
    var tentativa = digitado + tecla;

    // lista temporária
    var lista_teste = ds_list_create();

    switch (global.estado_atual_jogo) {
        case ESTADO_JOGO.MENU:
		show_debug_message(tentativa)
            with (obj_menu)
	        {
	            // Limpa a lista de palavras válidas antes de verificar
	            ds_list_clear(other.palavras_validas);

	            // Loop pelas opções de escrita (ds_list)
	            var tamanho = ds_list_size(opcoes_escrita);
	            for (var i = 0; i < tamanho; i++)
	            {
	                var palavra = ds_list_find_value(opcoes_escrita, i);

	                // Se o que o jogador digitou bate com o começo da palavra
	                if (string_copy(palavra, 1, string_length(tentativa)) == tentativa)
	                {
						show_debug_message(palavra)
	                    ds_list_add(other.palavras_validas, palavra);
	                }
	            }

	        }
			show_debug_message("Palavras válidas: " + string(ds_list_size(palavras_validas)));
        break;

        case ESTADO_JOGO.CUTSCENE:
            show_debug_message("CUTSCENE ativa");
            break;

        case ESTADO_JOGO.INICIO_FASE:
            show_debug_message("INICIO_FASE ativo");
            break;

        case ESTADO_JOGO.FASE:
            show_debug_message("FASE ativa");
            break;

        case ESTADO_JOGO.MINIGAME:
            show_debug_message("MINIGAME ativo");
            break;

        case ESTADO_JOGO.PAUSE:
            show_debug_message("PAUSE ativo");
            break;

        case ESTADO_JOGO.FIM_FASE:
            show_debug_message("FIM_FASE ativo");
            break;

        case ESTADO_JOGO.COMPRA:
            show_debug_message("COMPRA ativa");
            break;
	   }
		

	////verifica se tem o digitado no inicio de alguma palavra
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

    //// nenhuma palavra bate → ignora tecla
    //if (ds_list_size(lista_teste) == 0)
    //{
    //    ds_list_destroy(lista_teste);
    //    exit;
    //}

    //// se bate, usa a listagem de palavras_validas
    //ds_list_clear(palavras_validas);
    //ds_list_copy(palavras_validas, lista_teste);
    //ds_list_destroy(lista_teste);

    //// aceita a tecla
    //digitado = tentativa;

    //// só sobrou uma → ativa
    //if (ds_list_size(palavras_validas) == 1)
    //{
    //    alvo = palavras_validas[| 0];
    //}

    //exit;
}


//var palavra = alvo.palavra_final;
//var idx = string_length(digitado) + 1;

//if (string_char_at(palavra, idx) == tecla)
//{
//    digitado += tecla;

//    // completou
//    if (idx == string_length(palavra))
//    {
//        alvo.completo = true;
//        digitado = "";
//		alvo.palavra_final = scr_pegar_palavra();
//        alvo = noone;
//        ds_list_clear(palavras_validas);
//    }
//}
//else
//{
//    // erro com palavra ativa
//    if (ds_list_find_index(global.palavras.erradas, palavra) == -1)
//    {
//        ds_list_add(global.palavras.erradas, palavra);
//    }

//    // ignora letra
//}
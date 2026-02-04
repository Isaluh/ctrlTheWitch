//// ===== STEP EVENT - DIGITAÇÃO DE PALAVRAS =====

//// Pega a última tecla pressionada
//var tecla = keyboard_lastchar;
//if (tecla == "") exit; // nada foi digitado

//if (global.interacao_foco != noone && global.interacao_foco != id)
//{
//    exit;
//}
//show_debug_message(item_data.minigame_tipo + " | foco: " + string(global.interacao_foco == id));


//// Cria a lista de palavras válidas temporária
////var palavras_validas = ds_list_create();
//ds_list_clear(palavras_validas);

//// ===== BACKSPACE =====
//if (keyboard_check_pressed(vk_backspace))
//{
//    // Reseta completamente
//    with (obj_interacao)
//    {
//        indice_char = 0;
//        completo = false;
//        ativo = false;
//    }
    
//    digitado = "";            // limpa tudo que foi digitado
//	palavra_ativa = "";
//    keyboard_lastchar = "";   // limpa tecla
//	global.interacao_foco = noone;
//    ds_list_clear(palavras_validas);
    
//    show_debug_message("RESET"); 
//    exit;
//}

//// ===== ACUMULA TECLAS DIGITADAS =====
//if (!variable_instance_exists(id, "digitado")) {
//    digitado = ""; // inicializa
//}

//digitado += tecla;          
//keyboard_lastchar = "";   

//// ===== FILTRA PALAVRAS VÁLIDAS =====
////show_debug_message(ativo)
//if(!ativo){
//	//show_debug_message("listando palavras validas")
//	for (var i = 0; i < ds_list_size(global.palavras.em_uso); i++)
//	{
//	    var palavra = global.palavras.em_uso[| i];

//	    // Compara o início da palavra com tudo que foi digitado
//	    if (string_copy(palavra, 1, string_length(digitado)) == digitado)
//	    {
//	        // Verifica condições extras
//	        //if (!completo && item_data.palavra.visivel && !item_data.palavra.bloqueada)
//	        //{
//	        //    ds_list_add(palavras_validas, palavra);
//	        //}
//			ds_list_add(palavras_validas, palavra);
//	    }
//	}
//}

//// ===== DEBUG =====
////for (var i = 0; i < ds_list_size(palavras_validas); i++)
////{
////    show_debug_message(palavras_validas[| i]);
////}


//if(ds_list_size(palavras_validas) == 1 || palavra_ativa != ""){
//	//show_debug_message("verificando palavra")
//    var palavra_unica = palavras_validas[| 0];
//    ativo = true;
//	global.interacao_foco = id;
//	if(palavra_ativa == ""){
//		palavra_ativa = palavra_unica
//	}
//    //show_debug_message("definitiva");
//	//show_debug_message(palavra_ativa)
    
//    // Sincroniza o indice_char com o tamanho que o jogador acertou até agora
//    indice_char = string_length(digitado);
	
//	//show_debug_message(indice_char)
//	//show_debug_message(string_length(digitado))
//	//show_debug_message(indice_char <= string_length(palavra_ativa))
//    // Percorre a última tecla digitada
//    if (indice_char <= string_length(palavra_ativa))
//    {
//		//show_debug_message("entrei pra aumentar")
//		//show_debug_message(indice_char)
//        var letra_correta = string_char_at(palavra_ativa, indice_char);
//        // letra que o jogador acabou de digitar é a última de digitado
//        var ultima_letra = string_char_at(digitado, string_length(digitado));
		
//		//show_debug_message(letra_correta)
//		//show_debug_message(ultima_letra)
//		//show_debug_message(ultima_letra == letra_correta)
//		// letra correta
//        if (ultima_letra == letra_correta)
//        {
//            // Palavra completa
//            if (indice_char == string_length(palavra_ativa))
//            {
//                completo = true;
//		        ativo = false;
//				digitado = ""
//				palavra_ativa = ""

//		        // Remove da lista de palavras em uso
//		        var idx = ds_list_find_index(global.palavras.em_uso, palavra_final);
//		        if (idx != -1)
//		            ds_list_delete(global.palavras.em_uso, idx);

//		        // pegar nova palavra
//		        palavra_final = scr_pegar_palavra();
//		        indice_char = 0;
//		        ativo = false;
//				//show_debug_message("sim esta completo")
//				//show_debug_message(completo)
//				global.interacao_foco = noone;
//				exit;
//            }
//        }
//        else
//        {
//			// fazer a tremidinha
//			if (ds_list_find_index(global.palavras.erradas, palavra_ativa) == -1) {
//			    ds_list_add(global.palavras.erradas, palavra_ativa);
//			}
			
//			indice_char--
//            digitado = string_copy(palavra_ativa, 1, indice_char);
//			//show_debug_message(digitado)
//        }
//    }
//}


//if(keyboard_check_pressed(vk_escape)){
//	show_debug_message(palavra_final)
//}

// reação apenas
if (completo)
{
    if (instance_exists(obj_player))
    {
        obj_player.adicionar_alvo(id);
    }
    completo = false;
}

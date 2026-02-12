//// Pega a última tecla pressionada
//var tecla = keyboard_lastchar;
//if (tecla == "") exit;
//keyboard_lastchar = "";

//// Apagar (backspace)
//if (keyboard_check_pressed(vk_backspace)) {
//    // Apaga o texto digitado
//    digitado = "";
//    alvo = noone;
//    ds_list_clear(palavras_validas);
//    show_debug_message("RESET");
//    exit;
//}

//// Se não há um alvo (nenhuma palavra válida sendo digitada), procuramos palavras que comecem com o texto digitado
//if (alvo == noone) {
//    var tentativa = digitado + tecla;

//    // Lista temporária para armazenar palavras que podem ser completadas
//    var lista_teste = ds_list_create();

//    // Verifica se o texto digitado está no início de alguma palavra em opcoes_escrita
//    for (var i = 0; i < array_length(opcoes_escrita); i++) {
//        if (string_copy(opcoes_escrita[i], 1, string_length(tentativa)) == tentativa) {
//            ds_list_add(lista_teste, i);  // Armazenamos o índice da opção que corresponde
//        }
//    }

//    // Se nenhuma palavra bate, ignora a tecla
//    if (ds_list_size(lista_teste) == 0) {
//        ds_list_destroy(lista_teste);
//        exit;
//    }

//    // Se alguma palavra começa com o que o jogador digitou, atualizamos a lista de palavras válidas
//    ds_list_clear(palavras_validas);
//    ds_list_copy(palavras_validas, lista_teste);
//    ds_list_destroy(lista_teste);

//    // Aceita a tecla
//    digitado = tentativa;

//    // Se só restar uma opção válida, ela se torna o alvo
//    if (ds_list_size(palavras_validas) == 1) {
//        alvo = opcoes_escrita[palavras_validas[| 0]];  // Atribuímos a palavra completa
//    }

//    exit;
//}

//// Se já temos um alvo (uma palavra válida), verificamos se o jogador acertou a opção
//var palavra = alvo;
//var idx = string_length(digitado) + 1;

//if (string_char_at(palavra, idx) == tecla) {
//    digitado += tecla;

//    // Se o texto completo corresponder à palavra final
//    if (idx == string_length(palavra)) {
//        alvo = opcoes_escrita[palavras_validas[| 0]]; // A opção correta foi completada

//        // Realiza a ação correspondente à opção (ex: iniciar o jogo)
//        if (alvo == "Novo") {
//			global.estado_jogo.menu = false;
//			// futuramente é primeiro a cutscene
//			global.estado_jogo.fase = true;
//			room_goto(Room1)
//            // Aqui você pode chamar a função para iniciar o jogo
//        } else if (alvo == "Fases") {
//            show_message("Abrindo menu de fases...");
//            // Função para abrir o menu de fases
//        } else if (alvo == "Ajustes") {
//            show_message("Abrindo ajustes...");
//            // Função para abrir os ajustes
//        } else if (alvo == "Créditos") {
//            show_message("Exibindo créditos...");
//            // Função para exibir os créditos
//        } else if (alvo == "Sair") {
//			game_end();
//        }

//        // Reseta para o próximo comando
//        digitado = "";
//        alvo = noone;
//        ds_list_clear(palavras_validas);
//    }
//}

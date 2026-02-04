//// ===== PALAVRA =====
//palavra_base = global.pegar_palavra(); // palavra atribuída ao objeto
//palavra_final = palavra_base; // palavra modificada pela regra (nao todas)
//indice_char = 0;       // qual letra o jogador está digitando
//ativo = false;         // se este objeto está sendo digitado
//completo = false;   // se a palavra já foi concluída

//palavra_ativa = ""
//palavras_validas = ds_list_create();

//// valores normais
//mana_base = 10;          // quanto paga normalmente
//tempo_base = 300;        // paciência base (frames)

//// ===== VISUAL =====
//offset_y = -32;        // altura do texto acima do objeto

//// ===== LOCAL =====
//area_aprox = 40;
//item_x = x;
//item_y = y;

palavra_final = scr_pegar_palavra();
completo = false;

// visual
offset_y = -32;

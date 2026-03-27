//var npcs_na_mesa = [];

//// =============================
//// 🔍 BUSCAR NPCS NAS SUBPARADAS
//// =============================
//for (var i = 0; i < array_length(subParadas); i++)
//{
//    var p = subParadas[i];

//    if (p.npcAtual != noone)
//    {
//        array_push(npcs_na_mesa, p.npcAtual);
//    }
//}

//// =============================
//// 🎯 SE TEM NPC E AINDA NÃO GEROU
//// =============================
//if (array_length(npcs_na_mesa) > 0 && !pedido.visivel)
//{
//    // =============================
//    // 👑 ESCOLHE NPC LÍDER (aleatório)
//    // =============================
//    var npc_lider = npcs_na_mesa[irandom(array_length(npcs_na_mesa) - 1)];

//    var tipo = npc_lider.tipo_npc;
//    var regra = global.regras_npc[tipo];


//    // =============================
//    // 🔤 PALAVRA
//    // =============================
//    var palavra_base = scr_pegar_palavra();

//    if (palavra_base != "")
//    {
//        palavra.texto = regra.modificar_palavra(palavra_base);
//        palavra.visivel = true;
//    }

//    // =============================
//    // 🍔 PEDIDO (ESCALA COM GRUPO)
//    // =============================
//    var qtd_npcs = array_length(npcs_na_mesa);

//    var min_itens = qtd_npcs;          // 1 por NPC
//    var max_itens = qtd_npcs + 1;      // leve variação

//    pedido.itens = scr_pegar_pedido(global.fase_atual, min_itens, max_itens);
//    pedido.visivel = true;

//    // =============================
//    // 💬 UI
//    // =============================
//    balao.visivel = true;

//    show_debug_message("Mesa gerou pedido com " + string(qtd_npcs) + " NPCs");
//}
if (ehAssento && other.paradaPai == noone) {
    with (obj_parada_multipla) {
        if (idMesa == other.idMesaPai) {
            other.paradaPai = id;
            array_push(subParadas, other.id);
        }
    }
}

//if (!ehAssento && npcAtual != noone && !pedido.visivel)
//{
//    // =============================
//    // 🧠 PEGAR REGRA DO NPC
//    // =============================
//    var tipo = npcAtual.tipo_npc; // ⚠️ garante que o NPC tenha isso
//    var regra = global.regras_npc[tipo];


//    // =============================
//    // 🔤 GERAR PALAVRA
//    // =============================
//    var palavra_base = scr_pegar_palavra();

//    if (palavra_base != "")
//    {
//        var palavra_final = regra.modificar_palavra(palavra_base);

//        palavra.texto = palavra_final;
//        palavra.visivel = true;
//    }

//    // =============================
//    // 🍔 GERAR PEDIDO
//    // =============================
//    var fase_index = global.fase_atual;

//    var min_itens = 1;
//    var max_itens = 3;

//    var pedido_gerado = scr_pegar_pedido(fase_index, min_itens, max_itens);

//    pedido.itens = pedido_gerado;
//    pedido.visivel = true;

//    // =============================
//    // 💬 UI
//    // =============================
//    balao.visivel = true;
//}
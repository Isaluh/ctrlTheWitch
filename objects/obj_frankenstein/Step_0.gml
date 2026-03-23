 event_inherited();

if (parada != noone && instance_exists(parada))
{
    var dx = parada.parada_x;
    var dy = parada.parada_y;

    var dist = point_distance(x, y, dx, dy);

    if (dist > 4)
    {
        mp_potential_step(
            dx,
            dy,
            item_data.velocidade,
            false // não ignora sólidos
        );
    }
    else
    {
        x = dx;
        y = dy;

        speed = 0;
        hspeed = 0;
        vspeed = 0;
		
		item_data.estado = ESTADO_NPC.ESPERANDO_PEDIDO	
    }
}

if(item_data.estado == ESTADO_NPC.ESPERANDO_PEDIDO && palavra_final == ""){
	nova_palavra = scr_pegar_palavra();
	var regra = global.regras_npc[tipo_npc];
	if (is_undefined(regra)) {
		regra = global.regra_padrao;
	}
	palavra_final = regra.modificar_palavra(nova_palavra);
		
	show_debug_message(palavra_final)
	item_data.palavra.visivel = true

	item_data.pedido_atual = [];
	item_data.pedido_atual = scr_pegar_pedido(global.fase_atual, 1, 2);
	
	item_data.balao_pedido.visivel = true
	item_data.pedido.visivel = true
}

if(item_data.estado == ESTADO_NPC.INDO_CAIXA)
{
    show_debug_message("devo ir caixa");

    //var dx = item_data.parada_caixa.parada_x;
    //var dy = item_data.parada_caixa.parada_y;
    //var dist = point_distance(x, y, dx, dy);

    //if (dist > 4)
    //{
    //    mp_potential_step(dx, dy, item_data.velocidade, false);
    //}
    //else
    //{
    //    x = dx;
    //    y = dy;
    //    speed = 0;
    //    hspeed = 0;
    //    vspeed = 0;

    //    item_data.estado = ESTADO_NPC.PAGANDO; // estado final
    //    item_data.parada_caixa.disponivel = true; // libera a caixa
    //    item_data.parada_caixa.npcAtual = noone;
    //    show_debug_message("NPC chegou na caixa");
    //}
}
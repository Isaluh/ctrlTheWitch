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
	//criar pedido aleatorio
	
	// Popular pedido_atual (teste fixo)
	item_data.pedido_atual = [];

	array_push(item_data.pedido_atual, spr_vela);
	array_push(item_data.pedido_atual, spr_escama);
		
	// palavra so desbloqueia se tiver algum item do pedido no inventario
	item_data.balao_pedido.visivel = true
	item_data.pedido.visivel = true
}
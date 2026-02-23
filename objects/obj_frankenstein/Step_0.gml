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


//ajustar isso
if (item_data.estado == ESTADO_NPC.ESPERANDO_PEDIDO)
{
    var desbloqueia = false;

    for (var i = 0; i < array_length(item_data.pedido_atual); i++)
    {
        var item_pedido = item_data.pedido_atual[i];

        for (var j = 0; j < ds_list_size(global.inventario); j++)
        {
            if (global.inventario[| j] == item_pedido)
            {
                desbloqueia = true;
                break;
            }
        }

        if (desbloqueia) break;
    }

    item_data.palavra.bloqueada = !desbloqueia;
}
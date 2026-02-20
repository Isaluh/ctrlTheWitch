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
		nova_palavra = scr_pegar_palavra();
		// fazer essa modificação
		palavra_final = global.regras_npc[tipo_npc].modificar_palavra(nova_palavra)
		show_debug_message(palavra_final)
		item_data.palavra.visivel = true
		// palavra so desbloqueia se tiver algum item do pedido no inventario
		item_data.balao_pedido.visivel = true
		item_data.pedido.visivel = true
    }
}


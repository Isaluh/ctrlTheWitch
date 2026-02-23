// reação apenas
if (completo)
{
    if (instance_exists(obj_player))
    {
        obj_player.adicionar_alvo(id);
    }
    completo = false;
}


function verificar_pedido_inventario()
{
	show_debug_message("esta aqui")
    var desbloqueia = false;

    for (var i = 0; i < array_length(item_data.pedido_atual); i++)
    {
        var item_pedido = item_data.pedido_atual[i];
		show_debug_message(item_pedido)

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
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
    var desbloqueia = false;

    for (var i = 0; i < array_length(item_data.pedido_atual); i++)
    {
        var item_pedido = item_data.pedido_atual[i];

        for (var j = 0; j < ds_list_size(global.inventario); j++)
        {
            if (global.inventario[| j].sprite == item_pedido.sprite)
            {
                desbloqueia = true;
                break;
            }
        }

        if (desbloqueia) break;
    }

    item_data.palavra.bloqueada = !desbloqueia;
}
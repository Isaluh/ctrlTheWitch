// =============================
// 🎒 REMOVER ITEM COM TAB + NÚMERO
if(global.estado_atual_jogo != ESTADO_JOGO.FASE || global.estado_atual_jogo != ESTADO_JOGO.COMPRA) exit

if (keyboard_check(vk_tab))
{
	
    for (var i = 0; i < 9; i++)
    {
        if (keyboard_check_pressed(ord(string(i + 1))))
        {
            var index = i;

            if (index < ds_list_size(global.inventario))
            {
                ds_list_delete(global.inventario, index);
				with(obj_interacao){
					verificar_pedido_inventario()
				}
                show_debug_message("Removeu slot: " + string(index));
            }

            break;
        }
    }
}
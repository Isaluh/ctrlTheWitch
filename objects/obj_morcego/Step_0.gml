event_inherited();

switch (estado)
{
    //----------------------------------
    // Vai até o player
    //----------------------------------
    case ESTADO_NPC.INDO_PARADA:

        var dir = point_direction(x, y, obj_player.x, obj_player.y);

        x += lengthdir_x(velocidade, dir);
        y += lengthdir_y(velocidade, dir);

        if (point_distance(x, y, obj_player.x, obj_player.y) < 20)
        {
			if(ds_list_size(global.inventario) > 0){
				//remover do inventario o ultimo item
				var item = ds_list_find_value(global.inventario, ds_list_size(global.inventario) - 1);
				pegou_algo = item
				show_debug_message("pegou -> " + string(pegou_algo.sprite))
				ds_list_delete(global.inventario, ds_list_size(global.inventario) - 1);
			}
			else if(global.estado_fase.mana_pego > 0 && ds_list_size(global.inventario) == 0){
				//pegar uma quantia de mana
				global.estado_fase.mana_pego -= 10;
				pegou_algo = { tipo: noone, sprite: spr_mana, valor: 0 };
				show_debug_message("pegou -> " + string(pegou_algo))
			}
            estado = ESTADO_NPC.SAINDO;
        }

    break;
    //----------------------------------
    // Vai embora
    //----------------------------------
    case ESTADO_NPC.SAINDO:

        dir = point_direction(x, y, 507, 769);

        x += lengthdir_x(velocidade, dir);
        y += lengthdir_y(velocidade, dir);

        if (point_distance(x, y, 507, 769) < 10)
        {
            instance_destroy();
        }

    break;
}

function matou(){
	show_debug_message("matou morcego")
	if(pegou_algo.sprite == spr_mana){
		global.estado_fase.mana_pego += 10;
	}else if(pegou_algo != spr_mana){
		show_debug_message("voltar pro inventario: " + string(pegou_algo.sprite))
		ds_list_add(global.inventario, pegou_algo);
	}
	instance_destroy()
}
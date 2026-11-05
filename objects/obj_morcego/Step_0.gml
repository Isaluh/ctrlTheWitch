event_inherited();

if(global.estado_atual_jogo != ESTADO_JOGO.MENU && global.estado_atual_jogo != ESTADO_JOGO.MENU_FASES && global.estado_atual_jogo != ESTADO_JOGO.MENU_AJUSTES){
	depth = -1000;
}

if(global.estado_atual_jogo == ESTADO_JOGO.FASE) {
	switch (estado)
	{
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
					ds_list_delete(global.inventario, ds_list_size(global.inventario) - 1);
					
					with(obj_interacao){
						verificar_pedido_inventario()
					}
				}
				else if(global.estado_fase.mana_pego > 0 && ds_list_size(global.inventario) == 0){
					//pegar uma quantia de mana
					global.estado_fase.mana_pego -= 10;
					pegou_algo = { tipo: noone, sprite: spr_mana, valor: 0 };
				}
	            estado = ESTADO_NPC.SAINDO;
	        }

	    break;
	    case ESTADO_NPC.SAINDO:

	        dir = point_direction(x, y, 507, 769);

	        x += lengthdir_x(velocidade, dir);
	        y += lengthdir_y(velocidade, dir);

	        if (point_distance(x, y, 507, 769) < 10)
	        {
				obj_digitacao_controller.limpar_digitacao()
	            instance_destroy();
	        }

	    break;
	}
}

function matou(){
	if(pegou_algo != noone && pegou_algo.sprite == spr_mana){
		global.estado_fase.mana_pego += 10;
	}else if(pegou_algo != noone && pegou_algo != spr_mana){
		ds_list_add(global.inventario, pegou_algo);
	}
	scr_tocar_sfx(snd_morte_morcego);
	instance_destroy()
}
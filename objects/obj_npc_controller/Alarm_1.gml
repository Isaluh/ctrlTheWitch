if (global.estado_atual_jogo != ESTADO_JOGO.FASE)
{
    alarm[1] = room_speed * 5;
    exit;
}

// só da fase 3 em diante
if (global.fase_atual < 2)
{
    alarm[1] = room_speed * 10;
    exit;
}

// chance aumenta conforme a fase
var chance = clamp(10 + (global.fase_atual - 3) * 8, 10, 80);
var ran = irandom(20)
show_debug_message("chance: " + string(chance))
show_debug_message("num random: " + string(ran))

var tem_item = ds_list_size(global.inventario) > 0;
var tem_mana = global.estado_fase.mana_pego > 10;

show_debug_message("tem item? " + string(tem_item))
show_debug_message("tem mana? " + string(tem_mana))

if (ran < chance && (tem_item || tem_mana))
{
	show_debug_message("dentro da chance")
    if (!instance_exists(obj_morcego))
    {
		show_debug_message("criou morcego")
        var npc = instance_create_layer(507, 769, "npcs", obj_morcego);
		
		npc.visivel = true
		npc.estado = ESTADO_NPC.INDO_PARADA
		var palavra_base = scr_pegar_palavra();
		if (palavra_base != "")
		{
			npc.palavra.original = palavra_base
		    var palavra_final = npc.regra.modificar_palavra(palavra_base);
		    npc.palavra.texto = palavra_final;
		    npc.palavra.visivel = true
			npc.palavra.bloqueada = false
		}
    }
}

// próxima checagem
alarm[1] = irandom_range(room_speed * 15, room_speed * 30);
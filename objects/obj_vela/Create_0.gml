event_inherited();

sprite = spr_vela
tipo_interacao = TIPO_INTERACAO.ITEM
variante = TIPO_ITEM.VELA_RITUALISTICA
visivel = false
tempo = {
	max : 0,
	correndo : 0
}
valor = 10

minigame = noone
palavra = {
	texto : "",
	visivel : false,
	bloqueada : true
}
area_aprox = 50
area_x = x
area_y = y

atualizar_visibilidade_itens()

show_debug_message("id vela " + string(id))
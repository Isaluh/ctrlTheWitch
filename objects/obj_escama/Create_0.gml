event_inherited();

sprite = spr_escama
tipo_interacao = TIPO_INTERACAO.ITEM
variante = TIPO_ITEM.ESCAMAS_DE_DRAGAO
visivel = false
tempo = {
	max : 0,
	correndo : 0
}
valor = 12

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

show_debug_message("id escama " + string(id))
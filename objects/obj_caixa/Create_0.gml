event_inherited();

sprite = spr_caixa
tipo_interacao = TIPO_INTERACAO.ITEM
variante = TIPO_ITEM.CAIXA
visivel = true
tempo = {
	max : 0,
	correndo : 0
}
valor = 0

minigame = noone
palavra = {
	texto : "",
	visivel : true,
	bloqueada : false
}

palavra.texto = scr_pegar_palavra();
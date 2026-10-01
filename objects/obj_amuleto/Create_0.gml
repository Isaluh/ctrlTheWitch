event_inherited();

sprite = spr_amuleto
tipo_interacao = TIPO_INTERACAO.ITEM
variante = TIPO_ITEM.AMULETO
visivel = false
tempo = {
	max : 18,
	correndo : 18
}
valor = 22

minigame = MINIGAME_TIPO.AMULETO
palavra = {
	texto : "",
	visivel : false,
	bloqueada : true
}

atualizar_visibilidade_itens()

amuleto_aberto = false
selecionados = []
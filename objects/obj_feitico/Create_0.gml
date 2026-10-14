event_inherited();

sprite = spr_feitico
tipo_interacao = TIPO_INTERACAO.ITEM
variante = TIPO_ITEM.FEITICO
visivel = false
tempo = {
	max : 12,
	correndo : 12
}
valor = 30

minigame = MINIGAME_TIPO.FEITICO
palavra = {
	texto : "",
	visivel : false,
	bloqueada : true
}

atualizar_visibilidade_itens()

feitico_aberto = false
selecionados = []
event_inherited();

sprite = spr_varinha
tipo_interacao = TIPO_INTERACAO.ITEM
variante = TIPO_ITEM.VARINHA
visivel = false
tempo = {
	max : 12,
	correndo : 12
}
valor = 24

minigame = MINIGAME_TIPO.VARINHA
palavra = {
	texto : "",
	visivel : false,
	bloqueada : true
}

atualizar_visibilidade_itens()

varinha_aberto = false
selecionados = []

dados = noone
gabarito = noone
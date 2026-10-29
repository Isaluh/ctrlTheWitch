event_inherited();

sprite = spr_pocao
tipo_interacao = TIPO_INTERACAO.ITEM
variante = TIPO_ITEM.POCAO
visivel = false
tempo = {
	max : 12,
	correndo : 12
}
valor = 26

minigame = MINIGAME_TIPO.POCAO
palavra = {
	texto : "",
	visivel : false,
	bloqueada : true
}

atualizar_visibilidade_itens()

pocao_aberta = false
inst_alvo = noone
selecionados = []
event_inherited();

sprite = spr_saco
tipo_interacao = TIPO_INTERACAO.ITEM
variante = TIPO_EXTRA_ITEM.SACO
visivel = false
tempo = {
	max : 3,
	correndo : 3
}
valor = 1

minigame = noone
palavra = {
	texto : "",
	visivel : false,
	bloqueada : true
}

atualizar_visibilidade_itens_extra()

saco_aberto = false
itens_selecionados = []
itens_no_saco = [];

global.info_minigame = ds_list_create()
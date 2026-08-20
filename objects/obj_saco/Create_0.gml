event_inherited();

sprite = spr_saco
tipo_interacao = TIPO_INTERACAO.ITEM
variante = TIPO_EXTRA_ITEM.SACO
visivel = false
tempo = {
	max : 8,
	correndo : 8
}
valor = 0

minigame = noone
palavra = {
	texto : "",
	visivel : false,
	bloqueada : true
}

atualizar_visibilidade_itens_extra()

saco_aberto = false
itens_selecionados = []
em_tempo = false
possivel_pegar = false
itens_no_saco = [];

global.info_minigame = ds_list_create()
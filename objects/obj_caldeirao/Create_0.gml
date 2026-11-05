event_inherited();

tamanho_sobreposicao_bancada = 0
area_aprox = 78

sprite = spr_caldeirao
tipo_interacao = TIPO_INTERACAO.ITEM
variante = TIPO_EXTRA_ITEM.CALDEIRAO
visivel = false
//aumentar em 10% a velocidade se comprar melhoria
tempo = {
	max : 5,
	correndo : 5
}
valor = 0

minigame = noone
palavra = {
	texto : "",
	visivel : false,
	bloqueada : true
}

inst_alvo = noone

atualizar_visibilidade_itens_extra()


if (verificar_melhoria(TIPO_MELHORIAS.CALDEIRAO))
{
    tempo.max *= 0.95;
    tempo.correndo = tempo.max;
}
event_inherited();

sprite = spr_fantasma
tipo_interacao = TIPO_INTERACAO.NPC
variante = TIPO_NPC.FANTASMA
visivel = false

scr_init_npc(variante);

velocidade = 2
parada = noone
balao = {
	visivel : false
}
estado = ESTADO_NPC.DE_FORA

image_xscale = 0.11;
image_yscale = 0.11;
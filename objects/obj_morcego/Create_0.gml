event_inherited();

sprite = spr_morcego
tipo_interacao = TIPO_INTERACAO.NPC
variante = TIPO_NPC.MORCEGO
visivel = false

scr_init_npc(variante);

palavra = {
	original: "",
	texto : "",
	visivel: false,
	bloqueada: true,
}

balao = {
	visivel: false
}

velocidade = global.fase_atual < 6 ? 2 : 2.5
estado = ESTADO_NPC.DE_FORA

image_xscale = 0.1;
image_yscale = 0.1;

pegou_algo = noone
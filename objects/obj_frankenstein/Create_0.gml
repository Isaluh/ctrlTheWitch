tipo_npc = TIPO_NPC.FRANKENSTEIN;

event_inherited();

image_xscale = 0.1;
image_yscale = 0.1;


item_data = {
    id: TIPO_NPC.FRANKENSTEIN,
    sprite: spr_frankenstein,
	tipo: TIPO_INTERACAO.NPC,
	pedido_atual: noone,
	velocidade : 2,
	parada : noone,
	palavra: {
        visivel: false,
        bloqueada: true
    },
	balao_pedido: {
        visivel: false
    },
    pedido: {
        visivel: false
    },
	visivel : false,
	estado: ESTADO_NPC.DE_FORA
};

atualizar_visibilidade_npc()
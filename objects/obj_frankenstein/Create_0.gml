tipo_npc = TIPO_NPC.FRANKENSTEIN;

event_inherited();

offset_y = -100;

image_xscale = 0.2;
image_yscale = 0.2;


item_data = {
    id: TIPO_NPC.FRANKENSTEIN,
    sprite: spr_frankenstein,
	tipo: TIPO_INTERACAO.NPC,
	pedido_atual: [],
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
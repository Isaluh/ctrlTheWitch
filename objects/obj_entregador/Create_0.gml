tipo_npc = TIPO_NPC.HUMANO_ENTREGADOR;

event_inherited();

image_xscale = 0.1;
image_yscale = 0.1;


item_data = {
    id: TIPO_NPC.HUMANO_ENTREGADOR,
    sprite: spr_entregador,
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
	visivel : false
};

atualizar_visibilidade_por_fase();
event_inherited();

item_data = {
    id: TIPO_ITEM.AMULETO,
    sprite: spr_amuleto,
	tipo: TIPO_INTERACAO.ITEM,
	minigame_tipo: "AMULETO",
	palavra: {
        visivel: true,
        bloqueada: false
    },
	visivel : false
};

atualizar_visibilidade_por_fase();

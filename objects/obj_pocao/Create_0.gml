event_inherited();

item_data = {
    id: TIPO_ITEM.POCAO,
    sprite: spr_pocao,
	tipo: TIPO_INTERACAO.ITEM,
	minigame_tipo: "POCAO",
	palavra: {
        visivel: true,
        bloqueada: false
    },
	visivel : false
};

atualizar_visibilidade_por_fase();
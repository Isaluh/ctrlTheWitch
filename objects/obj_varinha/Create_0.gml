event_inherited();

item_data = {
    id: TIPO_ITEM.VARINHA,
    sprite: spr_varinha,
	tipo: TIPO_INTERACAO.ITEM,
	minigame_tipo: "VARINHA",
	palavra: {
        visivel: true,
        bloqueada: false
    },
	visivel : false
};

atualizar_visibilidade_por_fase();
event_inherited();

item_data = {
    id: TIPO_ITEM.FEITICO,
    sprite: spr_feitico,
	minigame_tipo: "FEITICO",
	tipo: TIPO_INTERACAO.ITEM,
	palavra: {
        visivel: true,
        bloqueada: false
    },
	visivel: false
};

atualizar_visibilidade_por_fase();

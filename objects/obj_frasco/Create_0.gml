event_inherited();

item_data = {
    id: TIPO_ITEM.FRASCO_DE_VIDRO,
    sprite: spr_frasco,
	tipo: TIPO_INTERACAO.ITEM,
	minigame_tipo: "",
	palavra: {
        visivel: true,
        bloqueada: false
    },
	visivel : false
};

atualizar_visibilidade_por_fase();

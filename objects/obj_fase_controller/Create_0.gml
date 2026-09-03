mana_visual = 0;
janela_melhoria = noone

fase = scr_descricao_inicio_fase(global.fase_atual)
info_inicio_fase = ds_list_create()
ds_list_add(info_inicio_fase,
	{texto: fase.titulo, x: 0.5, y: 0.35, color: c_black, variacao: TIPO_FONTE.TITULO},
	{texto: "", desenho: "obj_mana", x: 0.5, y: 0.43},
	{texto: "", desenho: "obj_mana_cortados", x: 0.5, y: 0.49},
    {texto: fase.descricao, x: 0.5, y: 0.55, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_center},
    {texto: "Menu", x: 0.616, y: 0.765,  variacao: TIPO_FONTE.ACAO, acao: "Menu"},
    {texto: "Iniciar", x: 0.717, y: 0.765, variacao: TIPO_FONTE.ACAO, acao: "Iniciar"},
)


info_fim_fase = ds_list_create();


info_pause_fase = ds_list_create();
ds_list_add(info_pause_fase,
	{texto: "Em manutenção mística...", x: 0.5, y: 0.5, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_center},
    {texto: "Menu", x: 0.513, y: 0.765, variacao: TIPO_FONTE.ACAO, acao: "Menu"},
    {texto: "Ir novamente", x: 0.615, y: 0.765, variacao: TIPO_FONTE.ACAO, acao: "novamente"},
    {texto: "Continuar", x: 0.717, y: 0.765, variacao: TIPO_FONTE.ACAO, acao: "Continuar"}
);

info_compra_fase = ds_list_create()
//ds_list_add(info_compra_fase,
//	{texto: "Mana Compra = " + string(global.mana_compra), x: 0.8, y: 0.05, variacao: TIPO_FONTE.ACAO},
//	{texto: "Inventário (3)", x: 0.4, y: 0.05, variacao: TIPO_FONTE.ACAO, acao: "Inventário"},
//	{texto: "Pronto", x: 0.8, y: 0.1, variacao: TIPO_FONTE.ACAO, acao: "Pronto"},
//)

info_item_compra = ds_list_create()
ds_list_add(info_item_compra,
	{texto: "Cancelar", x: 0.616, y: 0.767, variacao: TIPO_FONTE.ACAO, acao: "Cancelar"},
	{texto: "Comprar", x: 0.718, y: 0.767, variacao: TIPO_FONTE.ACAO, acao: "Comprar"},
)
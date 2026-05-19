mana_visual = 0;

info_inicio_fase = ds_list_create()
ds_list_add(info_inicio_fase,
	{texto: "Fase 1", x: 0.5, y: 0.36, color: c_black, align: fa_center},
	{texto: "", desenho: "mana_bar", x: 0.5, y: 0.4, align: fa_center},
    {texto: "Conheça a bruxinha Lis e a sua cabana.", x: 0.5, y: 0.55, color: c_black, align: fa_center},
    {texto: "Menu", x: 0.616, y: 0.768, align: fa_center, color: c_white, acao: "Menu"},
    {texto: "Iniciar", x: 0.717, y: 0.768, align: fa_center, color: c_white, acao: "Iniciar"},
)

info_fim_fase = ds_list_create();
ds_list_add(info_fim_fase,
    {texto: "Muito bem!", x: 0.5, y: 0.38, color: c_black, align: fa_center},
    {texto: "Que pena!", x: 0.5, y: 0.397, color: c_black, align: fa_center},
    {texto: "", desenho: "mana_bar", x: 0.5, y: 0.42, align: fa_center},
    {texto: "Menu", x: 0.513, y: 0.78, align: fa_center, acao: "Menu"},
    {texto: "Ir novamente", x: 0.615, y: 0.78, align: fa_center, acao: "novamente"},
    {texto: "Próximo", x: 0.717, y: 0.78, align: fa_center, acao: "Próximo"}
);

info_pause_fase = ds_list_create();
ds_list_add(info_pause_fase,
	{texto: "Em manutenção mística...", x: 0.5, y: 0.55, color: c_black, align: fa_center},
    {texto: "Menu", x: 0.513, y: 0.78, align: fa_center, color: c_white, acao: "Menu"},
    {texto: "Ir novamente", x: 0.615, y: 0.78, align: fa_center, color: c_white, acao: "novamente"},
    {texto: "Continuar", x: 0.717, y: 0.78, align: fa_center, color: c_white, acao: "Continuar"}
);
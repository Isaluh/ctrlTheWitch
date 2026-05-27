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
    {texto: "Muito bem!", x: 0.5, y: 0.36, color: c_black, align: fa_center},
    {texto: "Que pena!", x: 0.5, y: 0.36, color: c_black, align: fa_center},
    {texto: "", desenho: "mana_bar", x: 0.5, y: 0.4, align: fa_center},
	
	{texto: "Tempo: " + string(global.estado_fase.tempo_correndo), x: 0.38, y: 0.5, color: c_black, align: fa_left},
	{texto: "Mana: " + string(global.estado_fase.mana_pego), x: 0.38, y: 0.55, color: c_black, align: fa_left},
	{texto: "WPM: " + string(global.estado_fase.wpm), x: 0.38, y: 0.6, color: c_black, align: fa_left},
	{texto: "Precisão: " + string(global.estado_fase.precisao), x: 0.52, y: 0.5, color: c_black, align: fa_left},
	{texto: "Palavras completas: " + string(global.estado_fase.palavras_completadas), x: 0.52, y: 0.55, color: c_black, align: fa_left},
	{texto: "Palavras erradas: " + string(global.estado_fase.palavras_erradas), x: 0.52, y: 0.6, color: c_black, align: fa_left},
	
    {texto: "Menu", x: 0.516, y: 0.767, align: fa_center, acao: "Menu"},
    {texto: "Ir novamente", x: 0.616, y: 0.767, align: fa_center, acao: "novamente"},
    {texto: "Próximo", x: 0.718, y: 0.767, align: fa_center, acao: "Próximo"}
);


info_pause_fase = ds_list_create();
ds_list_add(info_pause_fase,
	{texto: "Em manutenção mística...", x: 0.5, y: 0.55, color: c_black, align: fa_center},
    {texto: "Menu", x: 0.513, y: 0.78, align: fa_center, color: c_white, acao: "Menu"},
    {texto: "Ir novamente", x: 0.615, y: 0.78, align: fa_center, color: c_white, acao: "novamente"},
    {texto: "Continuar", x: 0.717, y: 0.78, align: fa_center, color: c_white, acao: "Continuar"}
);
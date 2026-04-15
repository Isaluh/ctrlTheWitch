mana_visual = 0;
info_inicio_fase = ["Fase 1", "Menu", "Iniciar"]
opcoes_inicio_fase = ds_list_create();

ds_list_add(opcoes_inicio_fase,
    "", "Menu", "Iniciar"
);

info_fim_fase = ["Muito bem!", "Que pena!", "Menu", "Tentar de novo", "Próximo"]
opcoes_fim_fase = ds_list_create();

ds_list_add(opcoes_fim_fase,
    "", "", "Menu", "Tentar", "Próximo"
);

pause_fase = ["Menu", "Tentar de novo", "Continuar"]
opcoes_pause_fase = ds_list_create();

ds_list_add(opcoes_pause_fase,
    "Menu", "Tentar", "Continuar"
);
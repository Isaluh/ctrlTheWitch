if(global.estado_atual_jogo != ESTADO_JOGO.MENU && global.estado_atual_jogo != ESTADO_JOGO.MENU_FASES && global.estado_atual_jogo != ESTADO_JOGO.MENU_AJUSTES){
	depth = -(y + (sprite_get_height(sprite_index) * abs(image_yscale)) * 0.5 + tamanho_sobreposicao_bancada);
}

if(visivel && mudar_paciencia){
	for (var i = 0; i < array_length(global.regras_npc); i++)
    {
        // Morcego não recebe o bônus
        if (i == TIPO_NPC.MORCEGO) continue;

        global.regras_npc[i].tempo_mult *= 1.10;
    }
	
	mudar_paciencia = false
}
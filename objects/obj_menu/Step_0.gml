function menu_ir_para(alvo){
	if (alvo == "Novo") {
		// futuramente é primeiro a cutscene
		// depois inicio fase
		//global.estado_atual_jogo = ESTADO_JOGO.FASE
		global.estado_atual_jogo = ESTADO_JOGO.INICIO_FASE
		global.fase_atual = 0
		room_goto(Room1)
        // Aqui você pode chamar a função para iniciar o jogo
    } else if (alvo == "Fases") {
        show_message("Abrindo menu de fases...");
        // Função para abrir o menu de fases
    } else if (alvo == "Ajustes") {
        show_message("Abrindo ajustes...");
        // Função para abrir os ajustes
    } else if (alvo == "Créditos") {
        show_message("Exibindo créditos...");
        // Função para exibir os créditos
    } else if (alvo == "Sair") {
		game_end();
    }
}
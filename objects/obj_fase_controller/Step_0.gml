//if (global.estado_atual_jogo != ESTADO_JOGO.FASE) exit;

//pausar o jogo la tras

function fase_ir_para(alvo){
	if (alvo == "Menu") {
		global.estado_atual_jogo = ESTADO_JOGO.MENU
		global.fase_atual = noone
		room_goto(Menu)
    } else if (alvo == "Iniciar") {
        global.estado_atual_jogo = ESTADO_JOGO.FASE
		scr_iniciar_fase(global.fase_atual)
    } else if (alvo == "Tentar") {
        global.estado_atual_jogo = ESTADO_JOGO.FASE
		scr_iniciar_fase(global.fase_atual)
    } else if (alvo == "Próximo") {
        global.estado_atual_jogo = ESTADO_JOGO.FASE
		global.fase_atual = global.fase_atual+1
		//se fase atual for a ultima n tem proximo -> ou vai direto pra bonus
		scr_iniciar_fase(global.fase_atual)
    }
}
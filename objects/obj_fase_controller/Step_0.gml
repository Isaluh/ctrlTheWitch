//if (global.estado_atual_jogo != ESTADO_JOGO.FASE) exit;

//pausar o jogo la tras

function fase_ir_para(alvo){
	if (alvo == "Menu") {
		global.estado_atual_jogo = ESTADO_JOGO.MENU
		room_goto(rm_menu)
    } else if (alvo == "Iniciar") {
        global.estado_atual_jogo = ESTADO_JOGO.FASE
		scr_iniciar_fase(global.fase_atual)
    } else if (alvo == "novamente") {
        global.estado_atual_jogo = ESTADO_JOGO.INICIO_FASE
		//LIMPAR NPC E TAL
	} else if (alvo == "Continuar") {
        global.estado_atual_jogo = ESTADO_JOGO.FASE
    } else if (alvo == "Próximo") {
		global.estado_atual_jogo = ESTADO_JOGO.COMPRA
        //global.estado_atual_jogo = ESTADO_JOGO.FASE
		//global.fase_atual = global.fase_atual+1
		////se fase atual for a ultima n tem proximo -> ou vai direto pra bonus
		//scr_iniciar_fase(global.fase_atual)
    }
	
}

//Tempo
//if (global.estado_atual_jogo == ESTADO_JOGO.FASE) {
//    global.estado_fase.tempo_correndo += delta_time / 1000000;

//    var tempo_total = global.fases[global.fase_atual].tempo;
//    var tempo_passado = global.estado_fase.tempo_correndo;
//    var tempo_restante = max(0, tempo_total - tempo_passado);

//	//se tempo acabar e n tiver mais nenhum npc na tela, fim fase (tempo acabou n libera mais npc)
//    if (tempo_restante <= 0 && !instance_exists(obj_npc_parent)) {
        
//        global.estado_atual_jogo = ESTADO_JOGO.FIM_FASE;
//        // funções de finalização, mostrar tela de fim, sei lá.
//    }
//}

if (global.estado_atual_jogo == ESTADO_JOGO.FASE)
{
    global.estado_fase.tempo_correndo += delta_time / 1000000;

    var tempo_limite = global.fases[global.fase_atual].tempo;
    var tempo_total = global.estado_fase.tempo_correndo;

    // tempo visual da HUD
    global.estado_fase.tempo_restante = max(0, tempo_limite - tempo_total);

    // impede novos NPCs
    if (tempo_total >= tempo_limite)
    {
        global.estado_fase.spawn_encerrado = true;
    }

    // acabou tudo
    if (global.estado_fase.spawn_encerrado
    && !instance_exists(obj_npc_parent))
    {
        scr_finalizar_fase();
    }
}

if (global.estado_atual_jogo == ESTADO_JOGO.FASE)
{
    var objetivo = global.fases[global.fase_atual].mana_objetivo;
    
    // velocidade de enchimento (mana por segundo)
    //var velocidade = objetivo / 5; // enche em 5 segundos
    
    //global.estado_fase.mana_pego += velocidade * (delta_time / 1000000);
    
    // trava no máximo
    if (global.estado_fase.mana_pego > objetivo)
        global.estado_fase.mana_pego = objetivo;
		
	// ===== animação suave =====
    var alvo = global.estado_fase.mana_pego;
    var velocidade = 10;

    mana_visual = lerp(
        mana_visual,
        alvo,
        velocidade * (delta_time / 1000000)
    );

    // trava final
    if (abs(mana_visual - alvo) < 0.01)
    {
        mana_visual = alvo;
    }
}
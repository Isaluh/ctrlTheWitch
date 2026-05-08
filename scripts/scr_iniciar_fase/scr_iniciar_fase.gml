function scr_iniciar_fase(_idx)
{
    global.fase_atual = _idx;

    var fase = global.fases[_idx];

    // cria estado runtime
    global.estado_fase = scr_estado_fase(fase);

    // reset visual
    mana_visual = 0;

    // limpar entidades antigas
	//with (obj_npc_parent)
	//{
	//    instance_destroy();
	//}

    // estado do jogo
    global.estado_atual_jogo = ESTADO_JOGO.FASE;

    // música
    //scr_tocar_musica_fase(fase.id);

    show_debug_message("Iniciando fase " + string(fase.id));
}
if (completo)
{
    if (instance_exists(obj_player))
    {
        obj_player.adicionar_alvo(id);
    }
    completo = false;
}

if(global.estado_atual_jogo == ESTADO_JOGO.FASE || global.estado_atual_jogo == ESTADO_JOGO.MINIGAME || global.estado_atual_jogo == ESTADO_JOGO.PAUSE){
	depth = -y
}else{
	depth = 0
}
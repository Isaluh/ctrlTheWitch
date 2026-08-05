if (!spawn_ativo && global.estado_atual_jogo == ESTADO_JOGO.FASE)
{
    spawn_ativo = true;
    alarm[0] = irandom_range(90,120);
	
	alarm[1] = room_speed * 15;
}
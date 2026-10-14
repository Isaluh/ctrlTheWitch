if (completo)
{
    if (instance_exists(obj_player))
    {
        obj_player.adicionar_alvo(id);
    }
    completo = false;
}

if(global.estado_atual_jogo == ESTADO_JOGO.FASE){
	depth = -y;
	//depth = -(y + (sprite_get_height(sprite_index) * abs(image_yscale)) * 0.5 + 20);
}else{
	depth = 0
}
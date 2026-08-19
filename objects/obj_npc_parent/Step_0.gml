event_inherited();

if (global.estado_atual_jogo == ESTADO_JOGO.PAUSE || global.estado_atual_jogo == ESTADO_JOGO.MINIGAME)
{
    path_speed = 0;
}
else
{
    path_speed = velocidade;
}
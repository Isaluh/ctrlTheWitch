if (keyboard_check_pressed(vk_enter))
{
    global.digitado = "";
    global.alvo = noone;

    global.estado_atual_jogo = ESTADO_JOGO.MENU;

    room_goto(rm_menu);
}
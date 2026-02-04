event_inherited(); // herda o Step do pai

//show_debug_message("esta completo? feitico")
//show_debug_message(completo)
if (completo)
{
    if (instance_exists(obj_player))
    {
		show_debug_message(id)
        obj_player.adicionar_alvo(id); // manda o player ir até este item
    }

    completo = false; // evita disparar várias vezes
}
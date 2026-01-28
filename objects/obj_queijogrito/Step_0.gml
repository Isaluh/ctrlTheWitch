event_inherited(); // herda o Step do pai

if (completo)
{
    if (instance_exists(obj_player))
    {
        obj_player.alvo_item = id; // manda o player ir até este item
    }

    completo = false; // evita disparar várias vezes
}

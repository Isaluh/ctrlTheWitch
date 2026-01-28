event_inherited(); // herda o Step do pai

if (completo)
{
    if (instance_exists(obj_player))
    {
        obj_player.adicionar_alvo(id); // manda o player ir até este item
    }

    completo = false; // evita disparar várias vezes
}

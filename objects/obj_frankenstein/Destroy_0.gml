with(obj_npc_controller)
{
    npc_vivos--;
    
    if (npc_restantes <= 0 && npc_vivos <= 0)
    {
        scr_finalizar_fase();
    }
}
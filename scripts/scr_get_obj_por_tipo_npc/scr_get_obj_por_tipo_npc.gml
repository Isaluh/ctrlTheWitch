function scr_get_obj_por_tipo_npc(_tipo)
{
    switch (_tipo)
    {
        case TIPO_NPC.FRANKENSTEIN: return obj_frankenstein;
        case TIPO_NPC.FANTASMA:     return obj_fantasma;
        case TIPO_NPC.ZOMBIE:       return obj_zombie;
        case TIPO_NPC.ARANHA:       return obj_npc_aranha;
        case TIPO_NPC.HUMANO_ENTREGADOR: return obj_entregador;
        case TIPO_NPC.GATO:         return obj_gato;
        case TIPO_NPC.LOBISOMEM:    return obj_lobisomem;
        case TIPO_NPC.ELFO:         return obj_elfo;
        case TIPO_NPC.FADA:         return obj_fada;
        case TIPO_NPC.VAMPIRO:      return obj_vampiro;
        case TIPO_NPC.DEMONIO:      return obj_demonio;
    }

    return "";
}

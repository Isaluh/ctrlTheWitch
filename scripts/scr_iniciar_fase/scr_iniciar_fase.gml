function scr_iniciar_fase(_idx)
{
    global.fase_atual = global.fases[_idx];

    global.fase = global.fase_atual.id;
    global.slots_max = global.fase_atual.slots_max;
    global.mana = 0;
    global.mana_max = global.fase_atual.mana_objetivo;

	show_debug_message("Fase atual: " + string(global.fase));
    show_debug_message("Slots máximos: " + string(global.slots_max));
    show_debug_message("Mana atual: " + string(global.mana));
    show_debug_message("Mana máxima: " + string(global.mana_max));
}

function scr_save_game(fasesalvar, dadosFase)
{
    ini_open("fases.sav");

    // ===== GERAL =====
    ini_write_real("Geral", "fase_maxima", global.fase_maxima);
    ini_write_real("Geral", "mana_compra", global.mana_compra);
    ini_write_real("Geral", "slots", global.slots);
	// colocar as melhorias compradas
	//ini_write_real("Geral", "slots", global.slots);
	
	var fase_str = string(fasesalvar);
	while (string_length(fase_str) < 2)
	{
		fase_str = "0" + fase_str;
	}
	var sec = "Fase" + fase_str;

	ini_write_real(sec, "mana_pego", dadosFase.mana_pego);
	ini_write_real(sec, "tempo_correndo", dadosFase.tempo_correndo);
	ini_write_real(sec, "wpm", dadosFase.wpm);
	ini_write_real(sec, "precisao", dadosFase.precisao);
	ini_write_real(sec, "palavras_completadas", dadosFase.palavras_completadas);
	ini_write_real(sec, "palavras_erradas", dadosFase.palavras_erradas);
	ini_write_real(sec, "npc_restantes", dadosFase.npc_restantes);
	ini_write_real(sec, "fase_completa", true);

    ini_close();

    show_debug_message("Save salvo (INI)!");
}
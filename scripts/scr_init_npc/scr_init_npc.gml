function scr_init_npc(_tipo_npc)
{
	
    // valores BASE (100%)
    mana_base  = 10;
    tempo_base = 300; // frames (~5s)

    // pega regra
    var regra = global.regras_npc[_tipo_npc];
    if (is_undefined(regra)) {
        regra = global.regra_padrao;
    }

    // aplica regra
    mana_final = mana_base * regra.dinheiro_mult;
    tempo_paciencia = tempo_base * regra.tempo_mult;

    // garante que palavra_final exista
    //if (!variable_instance_exists(id, "palavra_final"))
    //{
    //    palavra_final = scr_pegar_palavra();
    //}

    //// aplica regra na palavra
    //palavra_final = regra.modificar_palavra(palavra_final);
}

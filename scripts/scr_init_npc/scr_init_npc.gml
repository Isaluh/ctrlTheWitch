function scr_init_npc(variante)
{
    // regra
    regra = global.regras_npc[variante];
    if (is_undefined(regra)) {
        regra = global.regra_padrao;
    }

    // tempo (paciencia)
    tempo = {
        max : ceil(global.paciencia_base * regra.tempo_mult),
        correndo : ceil(global.paciencia_base * regra.tempo_mult)
    };

    // pagamento (inicial vazio)
    valor = 0;
}
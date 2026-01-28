//verificar se esta digitando e se o q for digitado contem em algum filho que esta vivo na tela

// ativa uma palavra se nenhuma estiver ativa
if (keyboard_lastchar != "")
{
    var alguem_ativo = false;
    with (obj_interacao)
    {
        if (ativo)
        {
            alguem_ativo = true;
        }
    }

    // se ninguém está ativo ainda
    if (!alguem_ativo)
    {
        // só ativa se a primeira letra bater
        if (string_char_at(palavra, 1) == keyboard_lastchar)
        {
            ativo = true;
        }
    }
}

// se nada for ativado, não da procedimento
if (!ativo || completo) exit;

var tecla = keyboard_lastchar;

// backspace = reset
if (keyboard_check_pressed(vk_backspace))
{
    indice_char = 0;
    completo = false;
    ativo = false;
    keyboard_lastchar = "";
    show_debug_message("RESET");
    exit;
}


// verifica se a palavra esta sendo digitada certo
if (tecla != "")
{
	show_debug_message(tecla);
    var letra_esperada = string_char_at(palavra, indice_char + 1);

    if (tecla == letra_esperada)
    {
        indice_char++;

        // palavra completa?
        if (indice_char >= string_length(palavra))
        {
            completo = true;
            ativo = false;

            // ação final (temporária)
            show_debug_message("COMPLETO: " + palavra);
        }
    }
    else
    {
        // erro de digitação
        show_debug_message("ERRO");
    }

    // limpa a tecla
    keyboard_lastchar = "";
}

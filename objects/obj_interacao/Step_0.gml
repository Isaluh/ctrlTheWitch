//verificar se esta digitando e se o q for digitado contem em algum filho que esta vivo na tela

if (!ativo || completo) exit;
var tecla = keyboard_lastchar;

if (tecla != "")
{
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

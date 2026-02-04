// =====================
// DIGITAÇÃO GLOBAL
// =====================

var tecla = keyboard_lastchar;
if (tecla == "") exit;
keyboard_lastchar = "";

// ---------- BACKSPACE ----------
if (keyboard_check_pressed(vk_backspace))
{
    digitado = "";
    alvo = noone;
	ds_list_clear(palavras_validas);
    exit;
}

if (alvo == noone)
{
    var tentativa = digitado + tecla;
    ds_list_clear(palavras_validas);

    with (obj_interacao)
    {
        if (string_copy(palavra_final, 1, string_length(tentativa)) == tentativa)
        {
            ds_list_add(other.palavras_validas, id);
        }
    }

    // nenhuma palavra bate → ignora tecla
    if (ds_list_size(palavras_validas) == 0)
    {
        exit;
    }

    // aceita a tecla
    digitado = tentativa;

    // só uma sobrou → trava
    if (ds_list_size(palavras_validas) == 1)
    {
        alvo = palavras_validas[| 0];
    }

    exit;
}


var palavra = alvo.palavra_final;
var idx = string_length(digitado) + 1;

if (string_char_at(palavra, idx) == tecla)
{
    digitado += tecla;

    // completou
    if (idx == string_length(palavra))
    {
        alvo.completo = true;
        digitado = "";
        alvo = noone;
        ds_list_clear(palavras_validas);
    }
}
else
{
    // erro com palavra ativa
    if (ds_list_find_index(global.palavras.erradas, palavra) == -1)
    {
        ds_list_add(global.palavras.erradas, palavra);
    }

    // ignora letra
}

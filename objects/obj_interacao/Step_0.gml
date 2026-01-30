/// Step Event de obj_interacao

// --- captura a tecla digitada ---
var tecla = keyboard_lastchar;
if (tecla == "") exit; // nada foi digitado

// --- backspace = reset ---
if (keyboard_check_pressed(vk_backspace))
{
    with (obj_interacao)
    {
        indice_char = 0;
        completo = false;
        ativo = false;
    }
    keyboard_lastchar = "";
    show_debug_message("RESET");
    exit;
}

// --- ativa uma palavra se nenhuma estiver ativa ---
// verifica se alguém já está ativo
var alguem_ativo = false;
with (obj_interacao)
{
    if (ativo) alguem_ativo = true;
}

// --- lista de instâncias que ainda podem receber a letra digitada ---
var palavras_validas = ds_list_create();

with (obj_interacao)
{
    if (!completo && item_data.palavra.visivel && !item_data.palavra.bloqueada)
    {
        // pega a letra esperada de acordo com o índice
        var letra_esperada = string_char_at(palavra_final, indice_char + 1);

        // se a letra bate com a tecla digitada, ainda é válida
        if (letra_esperada == tecla)
        {
            ds_list_add(palavras_validas, id);
        }
    }
}

// --- se nenhuma palavra pode continuar, registra erro ---
if (ds_list_size(palavras_validas) == 0)
{
    // Cria lista de palavras erradas se ainda não existir
    if (!ds_exists(global.palavras.erradas, ds_type_list))
        global.palavras.erradas = ds_list_create();

    // só adiciona se ainda não estiver na lista
    if (ds_list_find_index(global.palavras.erradas, tecla) == -1)
        ds_list_add(global.palavras.erradas, tecla);

    ds_list_destroy(palavras_validas);
    keyboard_lastchar = "";
    exit;
}

// --- ativa a primeira palavra válida se ninguém estiver ativo ---
if (!alguem_ativo)
{
    for (var i = 0; i < ds_list_size(palavras_validas); i++)
    {
        var inst_id = palavras_validas[| i];
        with (inst_id)
        {
            ativo = true;
        }
        break; // só ativa a primeira
    }
}

ds_list_destroy(palavras_validas);

// --- processa letra da palavra ativa ---
if (!ativo || completo) exit; // ninguém está ativo ou já terminou

var letra_esperada = string_char_at(palavra_final, indice_char + 1);

if (tecla == letra_esperada)
{
    // letra correta
    indice_char++;

    // palavra completa?
    if (indice_char >= string_length(palavra_final))
    {
        completo = true;
        ativo = false;

        // Remove da lista de palavras em uso
        var idx = ds_list_find_index(global.palavras.em_uso, palavra_final);
        if (idx != -1)
            ds_list_delete(global.palavras.em_uso, idx);

        // pegar nova palavra
        palavra_final = scr_pegar_palavra();
        indice_char = 0;
        ativo = false;
    }
}
else
{
    // letra incorreta, registra na lista de palavras erradas
    if (!ds_exists(global.palavras.erradas, ds_type_list))
        global.palavras.erradas = ds_list_create();

    if (ds_list_find_index(global.palavras.erradas, palavra_final) == -1)
        ds_list_add(global.palavras.erradas, palavra_final);
}

// --- limpa a tecla para o próximo Step ---
keyboard_lastchar = "";

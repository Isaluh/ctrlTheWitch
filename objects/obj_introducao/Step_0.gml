
tempo_intro += delta_time / 1000000;

// Quantas letras deveriam estar visíveis neste momento
var letras_reveladas = clamp(
    floor(tempo_intro / intervalo_letra) + 1,
    0,
    quantidade_letras
);

// SOM DE DIGITAÇÃO
if (letras_reveladas > letras_som_processadas)
{
    var indice_global = 0;

    for (var i = 0; i < ds_list_size(info_introducao); i++)
    {
        var item = info_introducao[| i];

        if (variable_struct_exists(item, "texto"))
        {
            var texto = item.texto;
            var total = string_length(texto);

            for (var j = 1; j <= total; j++)
            {
                indice_global++;

                // Processa apenas as letras novas
                if (indice_global > letras_som_processadas
                && indice_global <= letras_reveladas)
                {
                    var tecla = string_char_at(texto, j);

                    if (tecla != " " && tecla != "\n" && tecla != "\r")
                    {
                        if (!audio_is_playing(snd_digitacao))
                        {
                            audio_play_sound(snd_digitacao, 1, false);
                        }
                    }
                }
            }
        }
    }

    letras_som_processadas = letras_reveladas;
}

// SOM DE FINALIZAÇÃO
if (tempo_intro >= tempo_fim_escrita && !som_final_tocado)
{
    som_final_tocado = true;

    // Evita que o som de digitação se sobreponha
    audio_stop_sound(snd_digitacao);

    audio_play_sound(snd_digitacao_certa, 1, false);
}

// AVANÇAR PARA O MENU
if (keyboard_check_pressed(vk_enter)
|| tempo_intro >= tempo_total_intro)
{
    // Não interrompe o som final se ele estiver tocando
    global.digitado = "";
    global.alvo = noone;

    global.estado_atual_jogo = ESTADO_JOGO.MENU;

    room_goto(rm_menu);
}

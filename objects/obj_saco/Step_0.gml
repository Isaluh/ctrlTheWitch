event_inherited();

function fazer_acao(){
	//vai abrir o inventário na tela no meio com numeros e vai selecionar os numeros que quiser
	saco_aberto = true
	global.estado_atual_jogo = ESTADO_JOGO.MINIGAME
	
}

if(saco_aberto)
{
	switch (global.digitado)
    {
        case "Empacotar":
            // fazer próxima etapa
        break;

        case "Sair":
            itens_selecionados = [];
            saco_aberto = false;
            global.estado_atual_jogo = ESTADO_JOGO.FASE;
        break;
    }

    // =========================
    // SELEÇÃO DOS SLOTS
    // =========================

    if (global.digitado != "")
    {
        var numero = real(global.digitado);

        // garante que realmente é um número válido
        if (numero >= 1 && numero <= global.slots)
        {
            var indice = numero - 1;

            // Só seleciona se ainda não estiver selecionado
            var pos = array_find_index(itens_selecionados, indice);

            if (pos == -1)
            {
                array_push(itens_selecionados, indice);
            }
            else
            {
                array_delete(itens_selecionados, pos, 1);
            }

            // MUITO IMPORTANTE:
            // limpar depois de processar o número
            global.digitado = "";
        }
    }
}

function slot_selecionado(_indice)
{
    return array_contains(itens_selecionados, _indice);
}


//function selecionar_item(_index)
//{
//    if (_index >= ds_list_size(global.inventario))
//        return;

//    // Já selecionado? Não adiciona novamente
//    for (var i = 0; i < array_length(itens_selecionados); i++)
//    {
//        if (itens_selecionados[i] == _index)
//        {
//            return;
//        }
//    }

//    array_push(itens_selecionados, _index);
//}

//function item_selecionado(_index)
//{
//    for (var i = 0; i < array_length(itens_selecionados); i++)
//    {
//        if (itens_selecionados[i] == _index)
//            return true;
//    }

//    return false;
//}

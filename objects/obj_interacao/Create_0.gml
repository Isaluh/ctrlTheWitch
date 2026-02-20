palavra_final = noone;
completo = false;

// altura do texto acima do objeto
offset_y = -50;

//local item / npc
area_aprox = 70;
item_x = x;
item_y = y;


function atualizar_visibilidade_itens()
{
    var fase = global.fases[global.fase_atual];
    item_data.visivel = array_contains(fase.itens_tipos, item_data.id);
	
	if (item_data.visivel)
    {
		palavra_final = scr_pegar_palavra();
		item_data.palavra.visivel = item_data.visivel;
    }else{
		instance_destroy()
	}
}


function atualizar_visibilidade_npc()
{
	show_debug_message("Ja tem palavra?")
	show_debug_message(palavra_final)
    var fase = global.fases[global.fase_atual];
    item_data.visivel = array_contains(fase.npc_tipos, item_data.id);
	palavra_final =  "";
	
    //if (item_data.visivel)
    //{
	//	 show_debug_message(string(item_data.id))
		 
    //    //palavra_final = scr_pegar_palavra();
    //}
}


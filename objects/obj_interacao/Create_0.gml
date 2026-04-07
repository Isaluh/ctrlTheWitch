completo = false

function atualizar_visibilidade_itens()
{
    var fase = global.fases[global.fase_atual];
    visivel = array_contains(fase.itens_tipos, variante);
	
	if (visivel)
    {
		palavra.texto = scr_pegar_palavra();
		show_debug_message(palavra.texto)
		palavra.visivel = visivel;
		show_debug_message(palavra.visivel)
    }else{
		instance_destroy()
	}
}
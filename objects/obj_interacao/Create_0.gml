completo = false

function atualizar_visibilidade_itens()
{
    var fase = global.fases[global.fase_atual];
    visivel = array_contains(fase.itens_tipos, variante);
	
	if (visivel)
    {
		palavra.texto = scr_pegar_palavra();
		palavra.visivel = visivel;
		palavra.bloqueada = false
    }else{
		instance_destroy()
	}
}
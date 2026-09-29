acao_vinculada = noone

info_menu = ds_list_create()
ds_list_add(info_menu,
	{texto: "Novo Jogo", variacao: TIPO_FONTE.ACAO, x: 0.9, y: 0.38, acao: "Novo"},
	{texto: "Continuar", variacao: TIPO_FONTE.ACAO, x: 0.733, y: 0.312, bloqueada: global.fase_maxima == noone || global.fase_maxima == 0, acao: "Continuar"},
	{texto: "Fases", variacao: TIPO_FONTE.ACAO, x: 0.58, y: 0.76, acao: "Fases"},
	{texto: "Guia", variacao: TIPO_FONTE.ACAO, x: 0.345, y: 0.72, acao: "Guia"},
    {texto: "Ajustes", variacao: TIPO_FONTE.ACAO, x: 0.605, y: 0.52, acao: "Ajustes"},
    {texto: "Créditos", variacao: TIPO_FONTE.ACAO, x: 0.19, y: 0.46, acao: "Créditos"},
	{texto: "Sair", variacao: TIPO_FONTE.ACAO, x: 0.88, y: 0.78, acao: "Sair"}
)

apagar_progresso = false
info_jogo_progresso = ds_list_create()
ds_list_add(info_jogo_progresso,
	{texto: "Novo Jogo?", variacao: TIPO_FONTE.TITULO, color: c_black, x: 0.5, y: 0.35},
	{texto: "Deseja apagar o seu progresso anterior", x: 0.5, y: 0.5, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_center},
	{texto: "e iniciar um novo jogo?", x: 0.5, y: 0.55, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_center},
	{texto: "Cancelar", x: 0.616, y: 0.765, variacao: TIPO_FONTE.ACAO, acao: "Cancelar"},
	{texto: "Apagar", x: 0.717, y: 0.765, variacao: TIPO_FONTE.ACAO, acao: "Apagar"},
)

info_menu_fases = ds_list_create()
ds_list_add(info_menu_fases,
	{texto: "01", x: 0.235, y: 0.4, variacao: TIPO_FONTE.ACAO, acao: "01"},
	{texto: "02", x: 0.338, y: 0.4, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima < 1, acao: "02"},
	{texto: "03", x: 0.444, y: 0.4, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima < 2, acao: "03"},
	{texto: "04", x: 0.55, y: 0.4, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima < 3, acao: "04"},
	{texto: "05", x: 0.653, y: 0.4, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima < 4, acao: "05"},
	{texto: "06", x: 0.755, y: 0.4, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima < 5, acao: "06"},
	
	{texto: "07", x: 0.235, y: 0.609, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima < 6, acao: "07"},
	{texto: "08", x: 0.338, y: 0.609, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima < 7, acao: "08"},
	{texto: "09", x: 0.444, y: 0.609, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima < 8, acao: "09"},
	{texto: "10", x: 0.55, y: 0.609, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima < 9, acao: "10"},
	{texto: "Bônus", x: 0.653, y: 0.609, variacao: TIPO_FONTE.ACAO, bloqueada: global.fase_maxima == noone || global.fase_maxima < 10, acao: "Bônus"},
    {texto: "X", x: 0.755, y: 0.609, bloqueada: true},

    {texto: "", desenho: spr_enter, x: 0.5, y: 0.78, visivel: false, acao: "enter"},
    {texto: "Voltar", variacao: TIPO_FONTE.ACAO, x: 0.5, y: 0.83, acao: "Voltar"},
)

info_menu_ajustes = ds_list_create()
fonte_usar = global.fonte
vol_geral = global.volume_geral
vol_msc = global.volume_musica
vol_sfx = global.volume_sfx
ds_list_add(info_menu_ajustes,
	{texto: "APARÊNCIA", x: 0.518, y: 0.3, variacao: TIPO_FONTE.TITULO, color: c_black},
	{texto: "Fonte:", x: 0.43, y: 0.35, align: fa_left, color: c_black},
	{texto: "principal", x: 0.51, y: 0.35, bloqueada: global.fonte == fnt_primaria, color: c_black, variacao: TIPO_FONTE.ACAO, acao: "principal"},
	{texto: "secundária", x: 0.58, y: 0.35, bloqueada: global.fonte != fnt_primaria, color: c_black, variacao: TIPO_FONTE.ACAO, acao: "secundária"},
	
	{texto: "SONS", x: 0.518, y: 0.42, variacao: TIPO_FONTE.TITULO, color: c_black},
	{texto: "Aúdio geral:", x: 0.43, y: 0.47, align: fa_left, color: c_black, acao: "geral"},
	{texto: "", desenho : spr_seta_con, x: 0.52, y: 0.47, visivel: false, acao: "direita"},
	{texto: string(global.volume_geral), x: 0.55, y: 0.47, color: c_black, acao: "valorGeral"},
	{texto: "", desenho: spr_seta, x: 0.58, y: 0.47, visivel: false, acao: "esquerda"},
	{texto: "Música:", x: 0.43, y: 0.52, align: fa_left, color: c_black, acao: "Música"},
	{texto: string(global.volume_musica), x: 0.55, y: 0.52, color: c_black, acao: "valorMusica"},
	{texto: "SFX:", x: 0.43, y: 0.57, align: fa_left, color: c_black, acao: "SFX"},
	{texto: string(global.volume_sfx), x: 0.55, y: 0.57, color: c_black, acao: "valorSfx"},

    {texto: "", desenho: spr_enter, x: 0.78, y: 0.867, visivel: false, acao: "enter"},
    {texto: "Voltar", x: 0.658, y: 0.855, acao: "Voltar"},
)

setaDireita = noone
setaEsquerda = noone
			
for (var j = 0; j < ds_list_size(info_menu_ajustes); j++) {
	var setas = info_menu_ajustes[| j];

	if (variable_struct_exists(setas, "acao") && setas.acao == "esquerda") {
		setaEsquerda = setas
	}
				
	if (variable_struct_exists(setas, "acao") && setas.acao == "direita") {
		setaDireita = setas
	}
}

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
guia_pagina = 1;

guia_titulo_atual = "";
guia_conteudo_atual = "";

info_menu_guia_1 = ds_list_create();

ds_list_add(info_menu_guia_1,

    // -------------------------------------------------
    // TÍTULOS - PÁGINA ESQUERDA
    // -------------------------------------------------

	  {
        texto: "JOGO",
        variacao: TIPO_FONTE.TITULO,
        x: 0.30,
        y: 0.16,
        align: fa_center,
        color: c_black
    },
	
    {
        texto: "Como Ctrl The Witch funciona?",
        variacao: TIPO_FONTE.ACAO,
        x: 0.14,
        y: 0.28,
        align: fa_left,
        color: c_black,
        acao: "funciona",

        conteudo:
        "Ctrl The Witch é um typing game, ou seja, todas as ações são realizadas digitando corretamente as palavras correspondentes à ação desejada.\n\n" +
        
        "No jogo, controlamos Lis, uma bruxinha comerciante de itens mágicos que atende diversos tipos de criaturas místicas. Cada cliente possui suas próprias particularidades, que podem afetar seu pagamento, paciência ou atendimento.\n\n" +
        
        "Pagamento: a mana é a moeda do jogo. Após ser atendido, o cliente vai até o balcão de pagamento, podendo pagar uma quantidade maior ou menor de mana de acordo com suas características.\n\n" +
        
        "Paciência: cada cliente possui um tempo de espera para ser atendido. Caso esse tempo se esgote, ele irá embora.\n\n" +
        
        "Atendimento: alguns clientes possuem modificações especiais nas palavras que precisam ser digitadas durante o atendimento."
    },


    {
        texto: "Palavras",
        variacao: TIPO_FONTE.ACAO,
        x: 0.14,
        y: 0.36,
        align: fa_left,
        color: c_black,
        acao: "Palavras",

        conteudo:
        "As palavras podem apresentar dois estados: contornada ou riscada.\n\n" +

        "Contornada: indica que a palavra está disponível e pode receber interação do jogador.\n\n" +

        "Riscada: indica que a palavra está bloqueada e, portanto, não pode receber interação naquele momento."
    },


    {
        texto: "Estrela em itens ou personagens",
        variacao: TIPO_FONTE.ACAO,
        x: 0.14,
        y: 0.44,
        align: fa_left,
        color: c_black,
        acao: "Estrela",

        conteudo:
        "Mostra que uma ação foi digitada e está programada, mas ainda não foi executada pelo jogador.\n\n" +

        "O ícone permanece visível até que o personagem chegue ao local e conclua a interação."
    },


    {
        texto: "Exclamação em itens",
        variacao: TIPO_FONTE.ACAO,
        x: 0.14,
        y: 0.52,
        align: fa_left,
        color: c_black,
        acao: "Exclamação",

        conteudo:
        "Quando um item apresenta um ícone de exclamação, significa que seu tempo de preparo foi concluído e ele está pronto para ser coletado."
    },


    {
        texto: "Teclas",
        variacao: TIPO_FONTE.ACAO,
        x: 0.14,
        y: 0.60,
        align: fa_left,
        color: c_black,
        acao: "Teclas",

        conteudo:
        "Caps Lock:\n\n" +

        "Indica o estado da tecla Caps Lock durante a digitação.\n\n\n" +

        "Tab:\n\n" +

        "Quando o jogador quiser descartar um item do inventário, basta pressionar a tecla Tab junto com o número correspondente ao slot em que o item está armazenado."
    },


    // -------------------------------------------------
    // NAVEGAÇÃO
    // -------------------------------------------------

    {
        texto: "Próximo",
        variacao: TIPO_FONTE.ACAO,
        x: 0.87,
        y: 0.809,
		color: c_black,
        acao: "Próximo"
    },

    {
        texto: "Voltar",
        variacao: TIPO_FONTE.ACAO,
        x: 0.14,
        y: 0.809,
		color: c_black,
        acao: "Voltar"
    }
);

guia_submenu = 0;


// =====================================================
// MENU PRINCIPAL DA SEGUNDA ABA
// =====================================================

info_menu_guia_2 = ds_list_create();

ds_list_add(info_menu_guia_2,

    {
        texto: "Interações",
        variacao: TIPO_FONTE.TITULO,
        x: 0.30,
        y: 0.16,
        align: fa_center,
        color: c_black
    },

    {
        texto: "Personagens",
        x: 0.14,
        y: 0.28,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Personagens"
    },

    {
        texto: "Personagens especiais",
        x: 0.14,
        y: 0.36,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "especiais"
    },

    {
        texto: "Itens",
        x: 0.14,
        y: 0.44,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Itens"
    },

    {
        texto: "Itens minigame",
        x: 0.14,
        y: 0.52,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "minigame"
    },

    {
        texto: "Anterior",
        x: 0.14,
        y: 0.809,
        variacao: TIPO_FONTE.ACAO,
		color: c_black,
        acao: "Anterior"
    }
);


// =====================================================
// PERSONAGENS
// =====================================================

info_guia_personagens = ds_list_create();

ds_list_add(info_guia_personagens,

{
        texto: "Personagens",
        variacao: TIPO_FONTE.TITULO,
        x: 0.30,
        y: 0.16,
        align: fa_center,
        color: c_black
    },
    {
        texto: "Aranha",
        x: 0.14, y: 0.28,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Aranha",

        conteudo:
        "Pagamento: 105%\n\n" +
        "Paciência: 80%\n\n" +
        "Atendimento: Padrão"
    },

    {
        texto: "Demônio",
        x: 0.14, y: 0.33,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Demônio",

        conteudo:
        "Pagamento: 70%\n\n" +
        "Paciência: 80%\n\n" +
        "Atendimento: Só caracteres e símbolos. Ex: \"!@#$%\""
    },

    {
        texto: "Elfa",
        x: 0.14, y: 0.38,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Elfa",

        conteudo:
        "Pagamento: 100%\n\n" +
        "Paciência: 100%\n\n" +
        "Atendimento: Padrão"
    },

    {
        texto: "Fada",
        x: 0.14, y: 0.43,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Fada",

        conteudo:
        "Pagamento: 90%\n\n" +
        "Paciência: 90%\n\n" +
        "Atendimento: Tudo em maiúsculo"
    },

    {
        texto: "Fantasma",
        x: 0.14, y: 0.48,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Fantasma",

        conteudo:
        "Pagamento: 100%\n\n" +
        "Paciência: 120%\n\n" +
        "Atendimento: Palavras terminam com \"BOO\""
    },


    {
        texto: "Frankenstein",
        x: 0.14, y: 0.53,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Frankenstein",

        conteudo:
        "Pagamento: 80%\n\n" +
        "Paciência: 100%\n\n" +
        "Atendimento: Padrão"
    },

    {
        texto: "Gato",
        x: 0.14, y: 0.58,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Gato",

        conteudo:
        "Pagamento: 100%\n\n" +
        "Paciência: 50%\n\n" +
        "Atendimento: Padrão"
    },

    {
        texto: "Lobisomem",
        x: 0.14, y: 0.63,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Lobisomem",

        conteudo:
        "Pagamento: 100%\n\n" +
        "Paciência: 100%\n\n" +
        "Atendimento: \"au\" no meio da palavra"
    },

    {
        texto: "Vampiro",
        x: 0.14, y: 0.68,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Vampiro",

        conteudo:
        "Pagamento: 90%\n\n" +
        "Paciência: 90%\n\n" +
        "Atendimento: Palavras começam em maiúsculo"
    },

    {
        texto: "Zombie",
        x: 0.14, y: 0.73,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Zombie",

        conteudo:
        "Pagamento: 105%\n\n" +
        "Paciência: 120%\n\n" +
        "Atendimento: Grunhidos. Ex: \"grrr\""
    },

    {
        texto: "Voltar",
        x: 0.14,
        y: 0.809,
        variacao: TIPO_FONTE.ACAO,
		color: c_black,
        acao: "Voltar"
    }
);


// =====================================================
// PERSONAGENS ESPECIAIS
// =====================================================

info_guia_personagens_especiais = ds_list_create();

ds_list_add(info_guia_personagens_especiais,

{
        texto: "Personagens Especiais",
        variacao: TIPO_FONTE.TITULO,
        x: 0.30,
        y: 0.16,
        align: fa_center,
        color: c_black
    },

    {
        texto: "Humano Entregador",
        x: 0.14,
        y: 0.30,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Entregador",

        conteudo:
        "Pagamento: 100%\n\n" +
        "Paciência: 100%\n\n" +
        "Atendimento: Tem mecânica diferente de outros clientes." + 
		"Ele só aceita itens empacotados, ou seja, ele só aceita o item: pacote."
    },

    {
        texto: "Morcego",
        x: 0.14,
        y: 0.42,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Morcego",

        conteudo:
        "Personagem inimigo, ele serve para atrapalhar o progresso do jogador. " +
        "Quando aparece ele rouba um item do inventário ou mana do jogador, " +
        "seguindo essa ordem de prioridade para o roubo."
    },

    {
        texto: "Voltar",
        x: 0.14,
        y: 0.809,
        variacao: TIPO_FONTE.ACAO,
		color: c_black,
        acao: "Voltar"
    }
);


// =====================================================
// ITENS COMUNS
// =====================================================

info_guia_itens = ds_list_create();

ds_list_add(info_guia_itens,

{
        texto: "Itens",
        variacao: TIPO_FONTE.TITULO,
        x: 0.30,
        y: 0.16,
        align: fa_center,
        color: c_black
    },

    {
        texto: "Voltar",
        x: 0.14,
        y: 0.809,
        variacao: TIPO_FONTE.ACAO,
		color: c_black,
        acao: "Voltar"
    }
);


// =====================================================
// ITENS ESPECIAIS
// =====================================================

info_guia_itens_especiais = ds_list_create();

ds_list_add(info_guia_itens_especiais,

{
        texto: "Itens com Minigame",
        variacao: TIPO_FONTE.TITULO,
        x: 0.30,
        y: 0.16,
        align: fa_center,
        color: c_black
    },

    {
        texto: "Amuleto",
        x: 0.14, y: 0.28,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Amuleto",
        conteudo: "Item com mecânica de minigame. O jogador deve descobrir " + 
		"e digitar as palavras do gabarito: 2 intenções antes da linha e " + 
		"1 domínio depois dela, antes que o tempo acabe."
    },

    {
        texto: "Feitiço",
        x: 0.14, y: 0.38,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Feitiço",
        conteudo: ""
    },

    {
        texto: "Pacote",
        x: 0.14, y: 0.48,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Pacote",
        conteudo: "É o item exclusivo do entregador humano. " + 
		"O pacote você pode escolher até 3 itens do inventário, " + 
		"selecionando seus respectivos espaços." + 
		"Depois é necessário esperar ele ficar pronto para poder entregar " +
		"para o entregador."
    },

    {
        texto: "Poção",
        x: 0.14, y: 0.58,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Poção",
        conteudo: ""
    },

    {
        texto: "Varinha",
        x: 0.14, y: 0.68,
        align: fa_left,
        color: c_black,
        variacao: TIPO_FONTE.ACAO,
        acao: "Varinha",

        conteudo:
        "Item que possui uma mecânica de minigame. Para completá-lo, " +
        "o jogador deve escolher e digitar corretamente o nome de 3 itens " +
        "exibidos no display antes que o tempo acabe."
    },

    {
        texto: "Voltar",
        x: 0.14,
        y: 0.809,
        variacao: TIPO_FONTE.ACAO,
		color: c_black,
        acao: "Voltar"
    }
);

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
// =====================================================
// CRÉDITOS
// =====================================================

info_menu_creditos = ds_list_create();

ds_list_add(info_menu_creditos,

    {
        texto: "CTRL THE WITCH",
        x: 0.5,
        y: 0.15,
        align: fa_center,
        variacao: TIPO_FONTE.TITULO
    },

    {
        texto: "Trabalho de Conclusão de Curso",
        x: 0.5,
        y: 0.20,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Desenvolvido em GameMaker",
        x: 0.5,
        y: 0.24,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "DESENVOLVIMENTO",
        x: 0.5,
        y: 0.35,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Augusto Lobo",
        x: 0.5,
        y: 0.40,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Heloisa Medeiros",
        x: 0.5,
        y: 0.44,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "ORIENTAÇÃO",
        x: 0.5,
        y: 0.55,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Prof. Gustavo Vinhal",
        x: 0.5,
        y: 0.60,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Prof. Gustavo Hilário",
        x: 0.5,
        y: 0.64,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "SENAI Fatesg",
        x: 0.5,
        y: 0.75,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },


);
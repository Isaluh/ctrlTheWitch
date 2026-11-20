acao_vinculada = noone

info_menu = ds_list_create()
ds_list_add(info_menu,
	{texto: "Novo Jogo", variacao: TIPO_FONTE.ACAO, x: 0.9, y: 0.38, acao: "Novo"},
	{texto: "Continuar", variacao: TIPO_FONTE.ACAO, x: 0.733, y: 0.312, bloqueada: global.fase_maxima == noone || global.fase_maxima == 0 || global.fase_maxima == 11, acao: "Continuar"},
	{texto: "Fases", variacao: TIPO_FONTE.ACAO, x: 0.58, y: 0.76, acao: "Fases"},
	{texto: "Estatísticas", variacao: TIPO_FONTE.ACAO, x: 0.465, y: 0.57, bloqueada: global.fase_maxima < 1, acao: "Estatísticas"},
	{texto: "Guia", variacao: TIPO_FONTE.ACAO, x: 0.345, y: 0.72, acao: "Guia"},
    {texto: "Ajustes", variacao: TIPO_FONTE.ACAO, x: 0.605, y: 0.52, acao: "Ajustes"},
    {texto: "Créditos", variacao: TIPO_FONTE.ACAO, x: 0.19, y: 0.46, acao: "Créditos"},
	{texto: "Sair", variacao: TIPO_FONTE.ACAO, x: 0.88, y: 0.78, acao: "Sair"},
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

menu_guia = [
    {
        texto: "JOGO",
        variacao: TIPO_FONTE.TITULO,
    },
    {
        texto: "Como Ctrl The Witch funciona?",
        variacao: TIPO_FONTE.ACAO,
        acao: "funciona"
    },
    {
        texto: "Palavras",
        variacao: TIPO_FONTE.ACAO,
        acao: "Palavras"
    },
    {
        texto: "Estrela em itens ou personagens",
        variacao: TIPO_FONTE.ACAO,
        acao: "Estrela",
    },
    {
        texto: "Exclamação em itens",
        variacao: TIPO_FONTE.ACAO,
        acao: "Exclamação",
    },
    {
        texto: "Teclas",
        variacao: TIPO_FONTE.ACAO,
        acao: "Teclas"
    },
	{
        texto: "Desempenho",
        variacao: TIPO_FONTE.ACAO,
        acao: "Desempenho"
    },
	{
        texto: "INTERAÇÕES",
        variacao: TIPO_FONTE.TITULO,
    },
	{
        texto: "Estágio de compras",
        variacao: TIPO_FONTE.ACAO,
        acao: "compras"
    },
    {
        texto: "Personagens",
        variacao: TIPO_FONTE.ACAO,
        acao: "Personagens"
    },
    {
        texto: "Itens",
        variacao: TIPO_FONTE.ACAO,
        acao: "Itens"
    },
	{
        texto: "Menu",
        variacao: TIPO_FONTE.ACAO,
		x: 0.3,
		y: 0.8,
        acao: "Menu"
    }
]

menu_guia_personagens = [
    {
        texto: "Personagens",
        variacao: TIPO_FONTE.TITULO
    },
    {
        texto: "Aranha",
        variacao: TIPO_FONTE.ACAO,
        acao: "Aranha"
    },

    {
        texto: "Demônio",
        variacao: TIPO_FONTE.ACAO,
        acao: "Demônio"
    },

    {
        texto: "Elfa",
        variacao: TIPO_FONTE.ACAO,
        acao: "Elfa"
    },

    {
        texto: "Fada",
        variacao: TIPO_FONTE.ACAO,
        acao: "Fada"
    },

    {
        texto: "Fantasma",
        variacao: TIPO_FONTE.ACAO,
        acao: "Fantasma"
    },

    {
        texto: "Frankenstein",
        variacao: TIPO_FONTE.ACAO,
        acao: "Frankenstein"
    },

    {
        texto: "Gato",
        variacao: TIPO_FONTE.ACAO,
        acao: "Gato"
    },

    {
        texto: "Lobisomem",
        variacao: TIPO_FONTE.ACAO,
        acao: "Lobisomem"
    },

    {
        texto: "Vampiro",
        variacao: TIPO_FONTE.ACAO,
        acao: "Vampiro"
    },

    {
        texto: "Zombie",
        variacao: TIPO_FONTE.ACAO,
        acao: "Zombie"
    },

    {
        texto: "Personagens Especiais",
        variacao: TIPO_FONTE.TITULO
    },

    {
        texto: "Humano Entregador",
        variacao: TIPO_FONTE.ACAO,
        acao: "Entregador"
    },

    {
        texto: "Morcego",
        variacao: TIPO_FONTE.ACAO,
        acao: "Morcego"
    },
	{
        texto: "Voltar",
        variacao: TIPO_FONTE.ACAO,
		x: 0.3,
		y: 0.8,
        acao: "Voltar"
    }
]

menu_guia_itens = [
    {
        texto: "Itens",
        variacao: TIPO_FONTE.TITULO
    },

    {
        texto: "Cinzas de fênix",
        variacao: TIPO_FONTE.SUBTITULO,
    },

    {
        texto: "Escamas de dragão",
        variacao: TIPO_FONTE.SUBTITULO,
    },

    {
        texto: "Frasco de vidro",
        variacao: TIPO_FONTE.SUBTITULO,
    },

    {
        texto: "Grimório",
        variacao: TIPO_FONTE.SUBTITULO,
    },

    {
        texto: "Lágrima de fada",
        variacao: TIPO_FONTE.SUBTITULO,
    },

    {
        texto: "Raiz de mandrágora",
        variacao: TIPO_FONTE.SUBTITULO,
    },

    {
        texto: "Runas gravadas em pedra",
        variacao: TIPO_FONTE.SUBTITULO,
    },

    {
        texto: "Vela ritualística",
        variacao: TIPO_FONTE.SUBTITULO,
    },

    {
        texto: "Itens com Minigame",
        variacao: TIPO_FONTE.TITULO
    },

    {
        texto: "Amuleto",
        variacao: TIPO_FONTE.ACAO,
        acao: "Amuleto"
    },

    {
        texto: "Feitiço",
        variacao: TIPO_FONTE.ACAO,
        acao: "Feitiço"
    },

    {
        texto: "Pacote",
        variacao: TIPO_FONTE.ACAO,
        acao: "Pacote"
    },

    {
        texto: "Poção",
        variacao: TIPO_FONTE.ACAO,
        acao: "Poção"
    },

    {
        texto: "Varinha",
        variacao: TIPO_FONTE.ACAO,
        acao: "Varinha"
    },
	{
        texto: "Voltar",
        variacao: TIPO_FONTE.ACAO,
		x: 0.3,
		y: 0.8,
        acao: "Voltar"
    }
]

info_menu_guia = ds_list_create();

var y_item = 0.14;
var incremento_y = 0.045;

for (var i = 0; i < array_length(menu_guia); i++)
{
	var item = menu_guia[i];

	var x_item = (item.variacao == TIPO_FONTE.TITULO)
	    ? 0.30
	    : 0.13;

	var align = (item.variacao == TIPO_FONTE.TITULO)
	    ? fa_center
	    : fa_left;
		
	x_item = variable_struct_exists(item, "x") ? item.x : x_item
	y_item = variable_struct_exists(item, "y") ? item.y : y_item

	ds_list_add(info_menu_guia, {
	    texto: item.texto,
	    variacao: item.variacao,
	    acao: variable_struct_exists(item, "acao") ? item.acao : undefined,
	    x: x_item,
	    y: y_item,
	    align: align,
		color: c_black
	});

	y_item += incremento_y;
}
	
//adicionar o titulo por fora
menu_guia_conteudo = {
    funciona: {
        conteudo: [
            "Ctrl The Witch é um typing game, ou seja, todas as ações são realizadas digitando corretamente as palavras correspondentes à ação desejada.",
            "No jogo, controlamos Lis, uma bruxinha comerciante de itens mágicos que atende diversos tipos de criaturas místicas. Cada cliente possui suas próprias particularidades, que podem afetar seu pagamento, paciência ou atendimento.",
            "Pagamento: a mana é a moeda do jogo. Após ser atendido, o cliente vai até o balcão de pagamento, podendo pagar uma quantidade maior ou menor de mana de acordo com suas características.",
            "Paciência: cada cliente possui um tempo de espera para ser atendido. Caso esse tempo se esgote, ele irá embora.",
            "Atendimento: alguns clientes possuem modificações especiais nas palavras que precisam ser digitadas durante o atendimento."
        ]
    },

    Palavras: {
        conteudo: [
            "As palavras podem apresentar dois estados: contornada ou riscada.",
            "Contornada: indica que a palavra está disponível e pode receber interação do jogador.",
            "Riscada: indica que a palavra está bloqueada e, portanto, não pode receber interação naquele momento."
        ]
    },

    Estrela: {
        desenho: [{
			sprite: spr_estrela,
			scale: 0.1
		}],
        conteudo: [
            "Mostra que uma ação foi digitada e está programada, mas ainda não foi executada pelo jogador.",
            "O ícone permanece visível até que o personagem chegue ao local e conclua a interação."
        ]
    },

    "Exclamação": {
        desenho: [{
			sprite: spr_aviso,
			scale: 0.1
		}],
        conteudo: [
            "Quando um item apresenta um ícone de exclamação, significa que seu tempo de preparo foi concluído e ele está pronto para ser coletado."
        ]
    },

    Teclas: {
        desenho: [{
			sprite: [spr_capslock, spr_tab, spr_seta_con, spr_seta, spr_enter],
			scale: 0.1
		}],
        conteudo: [
            "Caps Lock:",
            "Indica o estado da tecla Caps Lock durante a digitação.",
            "Tab:",
            "Quando o jogador quiser descartar um item do inventário, basta pressionar a tecla Tab junto com o número correspondente ao slot em que o item está armazenado.",
			"Setas e Enter:",
			"As teclas de seta para a direita, seta para a esquerda e Enter são utilizadas em momentos específicos do jogo, principalmente durante os minigames, mantendo suas funções convencionais de navegação e confirmação de ações."
        ]
    },
	
	Desempenho: {
        conteudo: [
            "Na aba de \"Estatísticas\", disponível no menu, é possível acompanhar o desempenho individual de cada fase, visualizando informações como velocidade de digitação (WPM), precisão, palavras completadas e erros cometidos. Ao final, é apresentado um resultado geral, calculado por meio de médias ponderadas pela quantidade de palavras completadas, considerando velocidade e precisão para definir uma classificação de desempenho."
        ]
    },
	
	compras: {
        conteudo: [
            "Ao longo do jogo, existem dois tipos de estágios: as fases de gameplay (1 a 10 e uma fase bônus) e o estágio de compras, disponibilizado após a conclusão de cada fase, ou ao selecionar continuar no menu. Nele, o jogador utiliza suas manas para adquirir melhorias:",
			"Inventário: permite ampliar os espaços disponíveis de dois para até oito, com custo de 2 manas por espaço.",
			"Paciência: aumenta em 15% a paciência dos clientes, sendo representada por decorações nas mesas. Custo único de 10 manas.",
			"Gorjeta: aumenta aleatoriamente o valor pago pelos clientes, sendo representada por uma placa próxima ao balcão de pagamento. Custo único de 6 manas.",
			"Pacote: disponibiliza um segundo pacote, permitindo preparar dois simultaneamente. Custo único de 4 manas.",
			"Poção: reduz em 10% o tempo de preparo das poções. Custo único de 6 manas."
        ]
    },

    // -------------------------------------------------

	Aranha: {
	    desenho: [{
	        sprite: spr_aranha,
	        scale: 0.12
	    }],

	    indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "105%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "80%"
	        }
	    ],

	    conteudo: [
	        "Atendimento: Padrão",
			"Contexto: Uma mãe generosa, que recompensa bem um bom atendimento. Entretanto, por ter bastante filhos, não gosta de esperar muito tempo."
	    ]
	},

    "Demônio": {
        desenho: [{
			sprite: spr_demonio,
			scale: 0.25
		}],
		indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "70%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "80%"
	        }
	    ],
        conteudo: [
            "Atendimento: Só caracteres e símbolos. Ex: \"!@#$%\"",
			"Contexto: É um cliente maldoso que brinca até mesmo em negócios mágicos. Além de ter pressa e pouca tolerância para atrasos."
        ]
    },

    Elfa: {
        desenho: [{
			sprite: spr_elfo,
			scale: 0.19
		}],
		indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "100%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "100%"
	        }
	    ],
        conteudo: [
            "Atendimento: Padrão",
			"Contexto: Acostumada a viver no seu tempo. Paga o valor justo e não se incomoda em esperar pelo pedido."
        ]
    },

    Fada: {
        desenho: [{
			sprite: spr_fada,
			scale: 0.23
		}],
		indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "90%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "90%"
	        }
	    ],
        conteudo: [
            "Atendimento: Tudo em maiúsculo",
			"Contexto: Barulhenta e exigente. Costuma pechinchar um pouco e prefere que tudo seja feito rapidamente."
        ]
    },

    Fantasma: {
        desenho: [{
			sprite: spr_fantasma,
			scale: 0.1
		}],
		indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "100%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "120%"
	        }
	    ],
        conteudo: [
            "Atendimento: Palavras terminam com \"BOO\"",
			"Contexto: Por já não pertencer ao mundo dos vivos, não tem grandes preocupações com o tempo, mas é justo no pagamento."
        ]
    },

    Frankenstein: {
        desenho: [{
			sprite: spr_frankenstein,
			scale: 0.25
		}],
		indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "80%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "100%"
	        }
	    ],
        conteudo: [
            "Atendimento: Padrão",
			"Contexto: Mente simplista, que não costuma gastar muito, mas também não tem pressa."
        ]
    },

    Gato: {
        desenho: [{
			sprite: spr_gato,
			scale: 0.1
		}],
		indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "100%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "60%"
	        }
	    ],
        conteudo: [
            "Atendimento: Padrão",
			"Contexto: Mimado e impaciente, acostumado a conseguir tudo na hora que deseja. Mas não se importa de pagar o preço justo."
        ]
    },
	
	Lobisomem: {
        desenho: [{
			sprite: spr_lobisomem,
			scale: 0.19
		}],
		indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "100%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "100%"
	        }
	    ],
        conteudo: [
            "Atendimento: \"AUU\" no meio da palavra",
			"Contexto: Cliente justo e tranquilo na maior parte do tempo, especialmente fora das noites de lua cheia."
        ]
    },

    Vampiro: {
        desenho: [{
			sprite: spr_vampiro,
			scale: 0.21
		}],
		indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "90%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "90%"
	        }
	    ],
        conteudo: [
            "Atendimento: Palavras começam em maiúsculo",
			"Contexto: Se acha melhor que os demais. Paga o quanto quer e espera ser atendido sem muita demora."
        ]
    },

    Zombie: {
        desenho: [{
			sprite: spr_zombie,
			scale: 0.25
		}],
		indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "105%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "120%"
	        }
	    ],
        conteudo: [
            "Atendimento: Grunhidos. Ex: \"grrr\"",
			"Contexto: Não pensa mais. Paga mais do que deveria e não tem noção de tempo."
        ]
    },

    Entregador: {
        desenho: [{
			sprite: spr_entregador,
			scale: 0.18
		}],
		indicadores: [
	        {
	            sprite: spr_mana,
	            texto: "100%"
	        },
	        {
	            sprite: spr_paciencia,
	            texto: "100%"
	        }
	    ],
        conteudo: [
            "Atendimento: Tem mecânica diferente de outros clientes. Ele só aceita itens empacotados, ou seja, ele só aceita o item: pacote.",
			"Contexto: Humano normal. Sente muito medo por estar em um ambiente cheio de criaturas perigosas, mas espera um tempo justo e faz o pagamento certo."
        ]
    },

    Morcego: {
        desenho: [{
			sprite: spr_morcego,
			scale: 0.15
		}],
        conteudo: [
            "Personagem inimigo, ele serve para atrapalhar o progresso do jogador. Quando aparece ele rouba um item do inventário ou mana do jogador, seguindo essa ordem de prioridade para o roubo."
        ]
    },

    // -------------------------------------------------

    Amuleto: {
        desenho: [{
			sprite: spr_amuleto,
			scale: 0.2
		}],
        conteudo: [
            "Item com mecânica de minigame. O jogador deve descobrir e digitar as palavras do gabarito: 2 intenções antes da linha e 1 domínio depois dela, antes que o tempo acabe."
        ]
    },

    "Feitiço": {
        desenho: [{
			sprite: spr_feitico,
			scale: 0.2
		}],
        conteudo: [
            "Item com mecânica de minigame. Para concluir deve-se apertar as teclas na ordem certa apresentada pelo padrão em tela. Existem quatro padrões possíveis."
        ]
    },

    Pacote: {
        desenho: [{
			sprite: spr_saco,
			scale: 0.2
		}],
        conteudo: [
            "É o item exclusivo do entregador humano. O pacote você pode escolher até 3 itens do inventário, selecionando seus respectivos espaços. Depois é necessário esperar ele ficar pronto para poder entregar para o entregador. Possível aquisição de melhoria, no qual libera mais um pacote para preparo."
        ]
    },

    "Poção": {
        desenho: [{
			sprite: spr_pocao,
			scale: 0.2
		}],
        conteudo: [
            "Item com mecânica de minigame. O preparo começa com a seleção da poção em si. Após um tempo de preparo, o jogador deve realizar um minigame no qual precisa selecionar quatro ingredientes na ordem correta, conforme o gabarito apresentado. A seleção é feita pelas setas esquerda e direita, e a confirmação pelo Enter ou seta para baixo. Ao final, a poção pronta deve ser retirada do caldeirão. Possível aquisição de melhoria de preparo 10% mais rápido."
        ]
    },

    Varinha: {
        desenho: [{
			sprite: spr_varinha,
			scale: 0.2
		}],
        conteudo: [
            "Item que possui uma mecânica de minigame. Para completá-lo, o jogador deve escolher e digitar corretamente o nome de 3 itens exibidos no display antes que o tempo acabe."
        ]
    }
};

info_menu_guia_conteudo = ds_list_create();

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


info_menu_estatisticas = ds_list_create()
//ds_list_add(info_menu_estatisticas,
//	{texto: "Fase 01", x: 0.14, y: 0.14, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "", x: 0.14, y: 0.2, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.08, y: 0.25, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.08, y: 0.3, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.14, y: 0.35, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.08, y: 0.4, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.08, y: 0.45, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Fase 02", x: 0.29, y: 0.14, variacao: TIPO_FONTE.TITULO, color: c_black, bloqueada: global.fase_maxima == noone || global.fase_maxima < 1},
//	{texto: "", x: 0.29, y: 0.2, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.23, y: 0.25, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.23, y: 0.3, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.29, y: 0.35, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.23, y: 0.4, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.23, y: 0.45, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Fase 03", x: 0.43, y: 0.14, variacao: TIPO_FONTE.TITULO, color: c_black, bloqueada: global.fase_maxima == noone || global.fase_maxima < 2},
//	{texto: "", x: 0.43, y: 0.2, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.37, y: 0.25, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.37, y: 0.3, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.43, y: 0.35, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.37, y: 0.4, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.37, y: 0.45, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Fase 04", x: 0.575, y: 0.14, variacao: TIPO_FONTE.TITULO, color: c_black, bloqueada: global.fase_maxima == noone || global.fase_maxima < 3},
//	{texto: "", x: 0.575, y: 0.2, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.515, y: 0.25, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.515, y: 0.3, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.575, y: 0.35, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.515, y: 0.4, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.515, y: 0.45, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Fase 05", x: 0.72, y: 0.14, variacao: TIPO_FONTE.TITULO, color: c_black, bloqueada: global.fase_maxima == noone || global.fase_maxima < 4},
//	{texto: "", x: 0.72, y: 0.2, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.66, y: 0.25, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.66, y: 0.3, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.72, y: 0.35, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.66, y: 0.4, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.66, y: 0.45, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Fase 06", x: 0.87, y: 0.14, variacao: TIPO_FONTE.TITULO, color: c_black, bloqueada: global.fase_maxima == noone || global.fase_maxima < 5},
//	{texto: "", x: 0.87, y: 0.2, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.81, y: 0.25, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.81, y: 0.3, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.87, y: 0.35, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.81, y: 0.4, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.81, y: 0.45, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Fase 07", x: 0.14, y: 0.49, variacao: TIPO_FONTE.TITULO, color: c_black, bloqueada: global.fase_maxima == noone || global.fase_maxima < 6},
//	{texto: "", x: 0.14, y: 0.59, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.08, y: 0.64, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.08, y: 0.69, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.14, y: 0.74, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.08, y: 0.79, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.08, y: 0.84, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Fase 08", x: 0.29, y: 0.49, variacao: TIPO_FONTE.TITULO, color: c_black, bloqueada: global.fase_maxima == noone || global.fase_maxima < 7},
//	{texto: "", x: 0.29, y: 0.59, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.23, y: 0.64, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.23, y: 0.69, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.29, y: 0.74, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.23, y: 0.79, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.23, y: 0.84, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Fase 09", x: 0.43, y: 0.49, variacao: TIPO_FONTE.TITULO, color: c_black, bloqueada: global.fase_maxima == noone || global.fase_maxima < 8},
//	{texto: "", x: 0.43, y: 0.59, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.37, y: 0.64, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.37, y: 0.69, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.43, y: 0.74, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.37, y: 0.79, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.37, y: 0.84, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Fase 10", x: 0.575, y: 0.49, variacao: TIPO_FONTE.TITULO, color: c_black, bloqueada: global.fase_maxima == noone || global.fase_maxima < 9},
//	{texto: "", x: 0.575, y: 0.59, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.515, y: 0.64, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.515, y: 0.69, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.575, y: 0.74, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.515, y: 0.79, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.515, y: 0.84, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Fase Bônus", x: 0.72, y: 0.49, variacao: TIPO_FONTE.TITULO, color: c_black, bloqueada: global.fase_maxima == noone || global.fase_maxima < 10},
//    {texto: "", x: 0.72, y: 0.59, desenho: "obj_mana", variacao: TIPO_FONTE.TITULO, color: c_black}, //mana
//	{texto: "WPM: ", x: 0.66, y: 0.64, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Precisão: ", x: 0.66, y: 0.69, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Palavras", x: 0.72, y: 0.74, variacao: TIPO_FONTE.TITULO, color: c_black},
//	{texto: "Completas:", x: 0.66, y: 0.79, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
//	{texto: "Erradas", x: 0.66, y: 0.84, variacao: TIPO_FONTE.SUBTITULO, color: c_black, align: fa_left},
	
//	{texto: "Resultado", x: 0.87, y: 0.49, variacao: TIPO_FONTE.TITULO, color: c_black},

//    {texto: "Voltar", variacao: TIPO_FONTE.ACAO, x: 0.5, y: 0.83, acao: "Voltar"},
//)

info_menu_creditos = ds_list_create();

ds_list_add(info_menu_creditos,

	{
        texto: "A fase Bônus foi liberada, procure-a em \"Fases\" para jogar!",
        x: 0.5,
        y: 0.08,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO,
		visivel: global.fase_maxima >= 9
    },
	
    {
		texto: "",
		desenho: spr_logo,
        x: 0.5,
        y: 0.22,
    },

    {
        texto: "Trabalho de Conclusão de Curso",
        x: 0.5,
        y: 0.32,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Desenvolvido em GameMaker",
        x: 0.5,
        y: 0.36,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "DESENVOLVIMENTO",
        x: 0.5,
        y: 0.47,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Augusto Lobo",
        x: 0.5,
        y: 0.52,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Heloisa Medeiros",
        x: 0.5,
        y: 0.56,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "ORIENTAÇÃO",
        x: 0.5,
        y: 0.67,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Prof. Gustavo Vinhal",
        x: 0.5,
        y: 0.72,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Prof. Gustavo Hilário",
        x: 0.5,
        y: 0.76,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "SENAI Fatesg",
        x: 0.5,
        y: 0.87,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },
);
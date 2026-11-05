function scr_regras_npc(){
	// Grunhidos (Zombie)
	global.lista_grunhidos = ds_list_create();
	ds_list_add(global.lista_grunhidos,
	    "grrr",
	    "urgh",
	    "ceeleebrro",
	    "ugh",
	    "raaar"
	);

	// Símbolos (Demônio)
	global.lista_simbolos = ds_list_create();
	ds_list_add(global.lista_simbolos,
	    "!@#$%",
	    "&%$#@!",
	    "§∆¶¥",
	    "@@!!##",
	    "#$!@*&"
	);


	// Padrao
	global.regra_padrao = {
	    tempo_mult : 1,
	    dinheiro_mult : 1,

	    modificar_palavra : function(palavra)
	    {
	        return palavra;
	    }
	};


	global.regras_npc = [];

	// GATO
	// Escondido, espera menos, vai embora se acabar tempo
	global.regras_npc[TIPO_NPC.GATO] = {
	    tempo_mult : 0.7,
	    dinheiro_mult : 1,

	    modificar_palavra : function(palavra)
	    {
	        return palavra;
	    }
	};


	// FANTASMA
	// Palavra termina com "BOO"
	global.regras_npc[TIPO_NPC.FANTASMA] = {
	    tempo_mult : 1.2,
	    dinheiro_mult : 1,

	    modificar_palavra : function(palavra)
	    {
	        return palavra + "BOO";
	    }
	};


	// ARANHA
	// Impaciente, paga mais
	global.regras_npc[TIPO_NPC.ARANHA] = {
	    tempo_mult : 0.8,
	    dinheiro_mult : 1.05,

	    modificar_palavra : function(palavra)
	    {
	        return palavra;
	    }
	};


	// LOBISOMEM
	// No meio da palavra tem "AUU"
	global.regras_npc[TIPO_NPC.LOBISOMEM] = {
	    tempo_mult : 1,
	    dinheiro_mult : 1,

	    modificar_palavra : function(palavra)
	    {
	        var meio = ceil(string_length(palavra) / 2);
	        return string_insert("AUU", palavra, meio);
	    }
	};


	// VAMPIRO
	// Elegante, começa com maiúscula
	global.regras_npc[TIPO_NPC.VAMPIRO] = {
	    tempo_mult : 0.9,
	    dinheiro_mult : 1.05,

	    modificar_palavra : function(palavra)
	    {
	        return string_upper(string_copy(palavra, 1, 1)) +
				string_copy(palavra, 2, string_length(palavra) - 1);
	    }
	};


	// ZOMBIE
	// Só grunhidos (VARIÁVEL)
	global.regras_npc[TIPO_NPC.ZOMBIE] = {
	    tempo_mult : 1.2,
	    dinheiro_mult : 0.8,

	    modificar_palavra : function(palavra)
	    {
	        var i = irandom(ds_list_size(global.lista_grunhidos) - 1);
	        return global.lista_grunhidos[| i];
	    }
	};
	
	// FRANKENSTEIN
	global.regras_npc[TIPO_NPC.FRANKENSTEIN] = {
		tempo_mult : 1,
		dinheiro_mult : 0.8,

		modificar_palavra : function(palavra)
		{
		    return palavra;
		}
	};


	// FADA
	// Exibida, tudo em maiúsculo
	global.regras_npc[TIPO_NPC.FADA] = {
	    tempo_mult : 0.9,
	    dinheiro_mult : 0.9,

	    modificar_palavra : function(palavra)
	    {
	        return string_upper(palavra);
	    }
	};


	// DEMÔNIO
	// Só símbolos (VARIÁVEL)
	global.regras_npc[TIPO_NPC.DEMONIO] = {
	    tempo_mult : 0.8,
	    dinheiro_mult : 0.7,

	    modificar_palavra : function(palavra)
	    {
	        var i = irandom(ds_list_size(global.lista_simbolos) - 1);
	        return global.lista_simbolos[| i];
	    }
	};


	// ELFO
	// Confuso, pedido sempre muda
	global.regras_npc[TIPO_NPC.ELFO] = {
	    tempo_mult : 1,
	    dinheiro_mult : 1,

	    modificar_palavra : function(palavra)
	    {
	        return palavra
	    }
	};
	
	// Entregador
	global.regras_npc[TIPO_NPC.HUMANO_ENTREGADOR] = {
	    tempo_mult : 1,
	    dinheiro_mult : 1,

	    modificar_palavra : function(palavra)
	    {
	        return palavra
	    }
	};
	
	// MORCEGO
	// npc q atrapalha
	global.regras_npc[TIPO_NPC.MORCEGO] = {
	    tempo_mult : 1,
	    dinheiro_mult : 1,

	    modificar_palavra : function(palavra)
	    {	
	        return string_copy(palavra, string_length(palavra) - 2, 3);
	    }
	};

}
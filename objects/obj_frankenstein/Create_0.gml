tipo_npc = TIPO_NPC.FRANKENSTEIN;

event_inherited();

offset_y = -100;

image_xscale = 0.2;
image_yscale = 0.2;


item_data = {
    id: TIPO_NPC.FRANKENSTEIN,
    sprite: spr_frankenstein,
	tipo: TIPO_INTERACAO.NPC,
	valor_pedido: 0,
	paciencia: 0,
	paciencia_max: 30,
	pedido_original: [],
	pedido_atual: [],
	velocidade : 2,
	parada : noone,
	palavra: {
        visivel: false,
        bloqueada: true
    },
	balao_pedido: {
        visivel: false
    },
    pedido: {
        visivel: false
    },
	visivel : false,
	estado: ESTADO_NPC.DE_FORA
};

// pegar a regra do NPC
var regra = global.regras_npc[tipo_npc];

// calcular paciência aplicando o tempo_mult
item_data.paciencia_max = ceil(global.paciencia_base * (regra != undefined ? regra.tempo_mult : 1));
item_data.paciencia = item_data.paciencia_max;
show_debug_message(item_data.paciencia_max)

atualizar_visibilidade_npc();
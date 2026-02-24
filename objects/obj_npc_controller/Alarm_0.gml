// agenda próximo spawn
alarm[0] = spawn_delay;

if(global.estado_atual_jogo != ESTADO_JOGO.FASE) exit;

var parada = noone;

// procura uma parada disponível
var total = instance_number(obj_parada);
for (var i = 0; i < total; i++) {
    var p = instance_find(obj_parada, i);
    if (p.disponivel) {
        parada = p;
        break;
    }
}

// se achou parada, cria npc
if (parada != noone) {

    var fase = global.fases[global.fase_atual];
    var npcs_disponiveis = fase.npc_tipos;

    var idx = irandom(array_length(npcs_disponiveis) - 1);
    var tipo_sorteado = npcs_disponiveis[idx];

    var obj_npc = scr_get_obj_por_tipo_npc(tipo_sorteado);

    var npc = instance_create_layer(-64, parada.y, "npcs", obj_npc);
    
    npc.parada = parada;
    parada.disponivel = false;
    parada.npcAtual = npc;
}

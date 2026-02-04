//var parada = noone;

//// procura uma parada disponível
//var total = instance_number(obj_parada);
//for (var i = 0; i < total; i++) {
//    var p = instance_find(obj_parada, i);
//    if (p.disponivel) {
//        parada = p;
//        break;
//    }
//}

//// se achou parada, cria npc
//if (parada != noone) {
//    var npc = instance_create_layer(-64, parada.y, "npcs", obj_npc_aranha);
    
//    npc.parada = parada;
//    parada.disponivel = false;
//    parada.npcAtual = npc;
//}

//// agenda próximo spawn
//alarm[0] = spawn_delay;

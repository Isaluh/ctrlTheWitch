//// agenda próximo spawn
//alarm[0] = spawn_delay;

//if(global.estado_atual_jogo != ESTADO_JOGO.FASE) exit;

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

//    var fase = global.fases[global.fase_atual];
//    var npcs_disponiveis = fase.npc_tipos;

//    var idx = irandom(array_length(npcs_disponiveis) - 1);
//    var tipo_sorteado = npcs_disponiveis[idx];

//    var obj_npc = scr_get_obj_por_tipo_npc(tipo_sorteado);

//    var npc = instance_create_layer(507, 769, "npcs", obj_npc);
    
//    npc.parada = parada;
//    parada.disponivel = false;
//    parada.npcAtual = npc;
//}

if (npc_restantes <= 0) exit;

var fase = global.fases[global.fase_atual]; 
// progresso da fase (0 → 1)
var progresso = global.estado_fase.tempo_correndo / fase.tempo;

// =============================
// 🎯 DEFINIR INTERVALO DINÂMICO
// =============================

var tempo_fase_frames = fase.tempo * delta_time / 1000000;
var intervalo_base = tempo_fase_frames / fase.npc_total;

var intervalo;

// BLOCO 1 — Início (0%–30%) → leve
if (progresso < 0.3)
{
    intervalo = intervalo_base * random_range(0.9, 1.2);
}// BLOCO 2 — Meio (30%–75%) → ritmo principal
else if (progresso < 0.75)
{
    intervalo = intervalo_base * random_range(0.6, 0.9);
}// BLOCO 3 — Final (75%–95%) → pico
else if (progresso < 0.95)
{
    intervalo = intervalo_base * random_range(0.4, 0.7);
}// FINALZINHO (últimos segundos) → respiro
else
{
    intervalo = intervalo_base * random_range(0.8, 1.3);
}

// =============================
// 🎲 SPAWN DUPLO CONTROLADO
// =============================

var quantidade_spawn = 1;

// spawn duplo só do meio pra frente
if (progresso > 0.4)
{
    var chance = lerp(5, fase.npc_spawn_duplo_chance, progresso);

    if (irandom(99) < chance && npc_restantes > 1)
    {
        quantidade_spawn = 2;
    }
}

// =============================
// 👥 CRIAR NPCS
// =============================

for (var s = 0; s < quantidade_spawn; s++)
{
    if (npc_restantes <= 0) break;

    var parada = noone;
    var total = instance_number(obj_parada);

    for (var i = 0; i < total; i++)
    {
        var p = instance_find(obj_parada, i);
        if (p.disponivel)
        {
            parada = p;
            break;
        }
    }

    if (parada != noone)
    {
        var npcs_disponiveis = fase.npc_tipos;
        var idx = irandom(array_length(npcs_disponiveis) - 1);
        var tipo_sorteado = npcs_disponiveis[idx];

        var obj_npc = scr_get_obj_por_tipo_npc(tipo_sorteado);
        var npc = instance_create_layer(507, 769, "npcs", obj_npc);

        npc.parada = parada;
        parada.disponivel = false;
        parada.npcAtual = npc;

        npc_restantes--;
        npc_vivos++;
    }
}

// =============================
// 🧠 MICRO PAUSA ALEATÓRIA
// =============================

if (irandom(100) < 15)
{
    intervalo += 40; // pequena pausa dramática
}

if (npc_restantes > 0)
{
    alarm[0] = intervalo;
}
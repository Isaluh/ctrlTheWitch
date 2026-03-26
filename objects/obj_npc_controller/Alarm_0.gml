//if (npc_restantes <= 0) exit;

//var fase = global.fases[global.fase_atual]; 
//// progresso da fase (0 → 1)
//var progresso = global.estado_fase.tempo_correndo / fase.tempo
//show_debug_message(fase)
//show_debug_message(progresso)

//// =============================
//// 🎯 DEFINIR INTERVALO DINÂMICO
//// =============================

//var tempo_fase_frames = fase.tempo * delta_time / 1000000;
//var intervalo_base = tempo_fase_frames / fase.npc_total;

//show_debug_message(tempo_fase_frames)
//show_debug_message(intervalo_base)

//var intervalo;

//// BLOCO 1 — Início (0%–30%) → leve
//if (progresso < 0.3)
//{
//    intervalo = intervalo_base * random_range(0.9, 1.2);
//}// BLOCO 2 — Meio (30%–75%) → ritmo principal
//else if (progresso < 0.75)
//{
//    intervalo = intervalo_base * random_range(0.6, 0.9);
//}// BLOCO 3 — Final (75%–95%) → pico
//else if (progresso < 0.95)
//{
//    intervalo = intervalo_base * random_range(0.4, 0.7);
//}// FINALZINHO (últimos segundos) → respiro
//else
//{
//    intervalo = intervalo_base * random_range(0.8, 1.3);
//}

//// =============================
//// 🎲 SPAWN DUPLO CONTROLADO
//// =============================

//var quantidade_spawn = 1;

//// spawn duplo só do meio pra frente
//if (progresso > 0.4)
//{
//    var chance = lerp(5, fase.npc_spawn_duplo_chance, progresso);

//    if (irandom(99) < chance && npc_restantes > 1)
//    {
//        quantidade_spawn = 2;
//    }
//}

//// =============================
//// 👥 CRIAR NPCS
//// =============================

//for (var s = 0; s < quantidade_spawn; s++)
//{
//    if (npc_restantes <= 0) break;

//    var parada = noone;
//    var total = instance_number(obj_parada);

//    for (var i = 0; i < total; i++)
//    {
//        var p = instance_find(obj_parada, i);
//        if (p.disponivel)
//        {
//            parada = p;
//            break;
//        }
//    }

//    if (parada != noone)
//    {
//        var npcs_disponiveis = fase.npc_tipos;
//        var idx = irandom(array_length(npcs_disponiveis) - 1);
//        var tipo_sorteado = npcs_disponiveis[idx];

//        var obj_npc = scr_get_obj_por_tipo_npc(tipo_sorteado);
//        var npc = instance_create_layer(507, 769, "npcs", obj_npc);

//        npc.parada = parada;
//        parada.disponivel = false;
//        parada.npcAtual = npc;
//		npc.item_data.estado = ESTADO_NPC.INDO_PARADA;

//        npc_restantes--;
//        npc_vivos++;
//    }
//}

//// =============================
//// 🧠 MICRO PAUSA ALEATÓRIA
//// =============================

//if (irandom(100) < 15)
//{
//    intervalo += 40; // pequena pausa dramática
//}

//if (npc_restantes > 0)
//{
//    alarm[0] = intervalo;
//}


// ===== ALARM[0] – SPAWN DE NPCS =====

// Sai se não houver NPC restante
if (npc_restantes <= 0) exit;

var fase = global.fases[global.fase_atual]; 

// progresso da fase (0 → 1)
var progresso = global.estado_fase.tempo_correndo / fase.tempo;

// DEBUG PRINCIPAL
show_debug_message("=== SPAWN ALARM ===");
show_debug_message("NPC restantes: " + string(npc_restantes));
show_debug_message("NPC vivos: " + string(npc_vivos));
show_debug_message("Progresso fase: " + string(progresso));

// =============================
// 🎯 INTERVALO DINÂMICO EM FRAMES
// =============================

// Calcula intervalo base em frames usando room_speed (FPS)
var intervalo_base = (fase.tempo * room_speed) / fase.npc_total;
var intervalo;

if (progresso < 0.3)
{
    intervalo = intervalo_base * random_range(0.9, 1.2);
}
else if (progresso < 0.75)
{
    intervalo = intervalo_base * random_range(0.6, 0.9);
}
else if (progresso < 0.95)
{
    intervalo = intervalo_base * random_range(0.4, 0.7);
}
else
{
    intervalo = intervalo_base * random_range(0.8, 1.3);
}

// =============================
// 🎲 SPAWN DUPLO CONTROLADO
// =============================
var quantidade_spawn = 1;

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
var total_paradas = instance_number(obj_parada);
var npcs_criados = 0;

for (var s = 0; s < quantidade_spawn; s++)
{
    if (npc_restantes <= 0) break;

    // busca parada disponível
    var parada = noone;
    for (var i = 0; i < total_paradas; i++)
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
        npc.item_data.estado = ESTADO_NPC.INDO_PARADA;

        npc_restantes--;
        npc_vivos++;
        npcs_criados++;
    }
}

// Debug final do spawn
show_debug_message("NPCs criados nesse spawn: " + string(npcs_criados));

// =============================
// 🧠 MICRO PAUSA ALEATÓRIA
// =============================
if (irandom(100) < 15)
{
    intervalo += 40; // pequena pausa dramática
}

// Reagenda alarm se ainda houver NPCs restantes
if (npc_restantes > 0)
{
    show_debug_message("Reagendando alarm para: " + string(intervalo) + " frames");
    alarm[0] = intervalo;
}
else
{
    show_debug_message("Todos NPCs spawnados!");
}
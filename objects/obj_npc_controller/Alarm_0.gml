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
// 🎯 INTERVALO DINÂMICO
// =============================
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
// 🎲 SPAWN DUPLO
// =============================
var quantidade_spawn = 1;

if (progresso > 0.4)
{
    var chance = lerp(5, fase.npc_spawn_duplo_chance, progresso);

    if (irandom(99) < chance && npc_restantes > 1)
    {
        quantidade_spawn = 2;
        show_debug_message("SPAWN DUPLO!");
    }
}

// =============================
// 👥 CRIAÇÃO
// =============================
var npcs_criados = 0;

// =============================
// 🎯 CASO ESPECIAL: SPAWN DUPLO → USAR MESA
// =============================
if (quantidade_spawn == 2)
{
    var mesas_validas = [];

    with (obj_parada_multipla)
    {
        var livres = 0;

        for (var i = 0; i < array_length(subParadas); i++)
        {
            if (subParadas[i].disponivel)
            {
                livres++;
            }
        }

        if (livres >= 2)
        {
            array_push(mesas_validas, id);
        }
    }

    if (array_length(mesas_validas) > 0)
    {
        var mesa = mesas_validas[irandom(array_length(mesas_validas) - 1)];

        var usados = 0;

        for (var i = 0; i < array_length(mesa.subParadas); i++)
        {
            var parada = mesa.subParadas[i];

            if (!parada.disponivel) continue;

            // cria NPC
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
            usados++;

            if (usados >= 2 || npc_restantes <= 0) break;
        }
    }
    else
    {
        // fallback: vira spawn normal
        quantidade_spawn = 1;
    }
}

// =============================
// 👤 SPAWN NORMAL (OU FALLBACK)
// =============================
if (quantidade_spawn == 1)
{
    // pega TODAS paradas livres
    var paradas_livres = [];
    var total_paradas = instance_number(obj_parada);

    for (var i = 0; i < total_paradas; i++)
    {
        var p = instance_find(obj_parada, i);
        if (p.disponivel)
        {
            array_push(paradas_livres, p);
        }
    }

    if (array_length(paradas_livres) > 0)
    {
        var parada = paradas_livres[irandom(array_length(paradas_livres) - 1)];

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

// =============================
// DEBUG FINAL
// =============================
show_debug_message("NPCs criados: " + string(npcs_criados));

// =============================
// 🧠 MICRO PAUSA
// =============================
if (irandom(100) < 15)
{
    intervalo += 40;
}

// =============================
// 🔁 REAGENDAR
// =============================
if (npc_restantes > 0)
{
    alarm[0] = intervalo;
}
else
{
    show_debug_message("Todos NPCs spawnados!");
}
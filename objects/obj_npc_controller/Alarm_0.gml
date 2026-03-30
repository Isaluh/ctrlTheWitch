//// Sai se não houver NPC restante
//if (npc_restantes <= 0) exit;

//var fase = global.fases[global.fase_atual]; 

//// progresso da fase (0 → 1)
//var progresso = global.estado_fase.tempo_correndo / fase.tempo;

//// DEBUG PRINCIPAL
//show_debug_message("=== SPAWN ALARM ===");
//show_debug_message("NPC restantes: " + string(npc_restantes));
//show_debug_message("NPC vivos: " + string(npc_vivos));
//show_debug_message("Progresso fase: " + string(progresso));

//// =============================
//// 🎯 INTERVALO DINÂMICO
//// =============================
//var intervalo_base = (fase.tempo * room_speed) / fase.npc_total;
//var intervalo;

//if (progresso < 0.3)
//{
//    intervalo = intervalo_base * random_range(0.9, 1.2);
//}
//else if (progresso < 0.75)
//{
//    intervalo = intervalo_base * random_range(0.6, 0.9);
//}
//else if (progresso < 0.95)
//{
//    intervalo = intervalo_base * random_range(0.4, 0.7);
//}
//else
//{
//    intervalo = intervalo_base * random_range(0.8, 1.3);
//}

//// =============================
//// 🎲 SPAWN DUPLO
//// =============================
//var quantidade_spawn = 1;

//if (progresso > 0.4)
//{
//    var chance = lerp(5, fase.npc_spawn_duplo_chance, progresso);

//    if (irandom(99) < chance && npc_restantes > 1)
//    {
//        quantidade_spawn = 2;
//        show_debug_message("SPAWN DUPLO!");
//    }
//}

//// =============================
//// 👥 CRIAÇÃO
//// =============================
//var npcs_criados = 0;

//// =============================
//// 🎯 CASO ESPECIAL: SPAWN DUPLO → USAR MESA
//// =============================
//if (quantidade_spawn == 2)
//{
//    var mesas_validas = [];

//    with (obj_parada_multipla)
//    {
//        var livres = 0;

//        for (var i = 0; i < array_length(subParadas); i++)
//        {
//            if (subParadas[i].disponivel)
//            {
//                livres++;
//            }
//        }

//        if (livres >= 2)
//        {
//            array_push(mesas_validas, id);
//        }
//    }

//    if (array_length(mesas_validas) > 0)
//    {
//        var mesa = mesas_validas[irandom(array_length(mesas_validas) - 1)];

//        var usados = 0;

//        for (var i = 0; i < array_length(mesa.subParadas); i++)
//        {
//            var parada = mesa.subParadas[i];

//            if (!parada.disponivel) continue;

//            // cria NPC
//            var npcs_disponiveis = fase.npc_tipos;
//            var idx = irandom(array_length(npcs_disponiveis) - 1);
//            var tipo_sorteado = npcs_disponiveis[idx];

//            var obj_npc = scr_get_obj_por_tipo_npc(tipo_sorteado);
//            var npc = instance_create_layer(507, 769, "npcs", obj_npc);

//            npc.parada = parada;
//            parada.disponivel = false;
//            parada.npcAtual = npc;
//            npc.item_data.estado = ESTADO_NPC.INDO_PARADA;

//            npc_restantes--;
//            npc_vivos++;
//            npcs_criados++;
//            usados++;

//            if (usados >= 2 || npc_restantes <= 0) break;
//        }
//    }
//    else
//    {
//        // fallback: vira spawn normal
//        quantidade_spawn = 1;
//    }
//}

//// =============================
//// 👤 SPAWN NORMAL (OU FALLBACK)
//// =============================
//if (quantidade_spawn == 1)
//{
//    // pega TODAS paradas livres
//    var paradas_livres = [];
//    var total_paradas = instance_number(obj_parada);

//    for (var i = 0; i < total_paradas; i++)
//    {
//        var p = instance_find(obj_parada, i);
//        if (p.disponivel)
//        {
//            array_push(paradas_livres, p);
//        }
//    }

//    if (array_length(paradas_livres) > 0)
//    {
//        var parada = paradas_livres[irandom(array_length(paradas_livres) - 1)];

//        var npcs_disponiveis = fase.npc_tipos;
//        var idx = irandom(array_length(npcs_disponiveis) - 1);
//        var tipo_sorteado = npcs_disponiveis[idx];

//        var obj_npc = scr_get_obj_por_tipo_npc(tipo_sorteado);
//        var npc = instance_create_layer(507, 769, "npcs", obj_npc);

//        npc.parada = parada;
//        parada.disponivel = false;
//        parada.npcAtual = npc;
//        npc.item_data.estado = ESTADO_NPC.INDO_PARADA;

//        npc_restantes--;
//        npc_vivos++;
//        npcs_criados++;
//    }
//}

//// =============================
//// DEBUG FINAL
//// =============================
//show_debug_message("NPCs criados: " + string(npcs_criados));

//// =============================
//// 🧠 MICRO PAUSA
//// =============================
//if (irandom(100) < 15)
//{
//    intervalo += 40;
//}

//// =============================
//// 🔁 REAGENDAR
//// =============================
//if (npc_restantes > 0)
//{
//    alarm[0] = intervalo;
//}
//else
//{
//    show_debug_message("Todos NPCs spawnados!");
//}




/// alarm[0] do obj_npc_controller
// =============================
// SPAWN DE NPCS - COM DEBUG
// =============================

if (npc_restantes <= 0)
{
    //show_debug_message("Todos NPCs spawnados! Saindo do script...");
    exit;
}

// =============================
// 📊 PROGRESSO DA FASE
var progresso = global.estado_fase.tempo_correndo / fase.tempo;
//show_debug_message("Progresso da fase: " + string(progresso));
//show_debug_message("NPCs restantes antes do spawn: " + string(npc_restantes));

// =============================
// ⏱ INTERVALO DINÂMICO
var intervalo_base = (fase.tempo * room_speed) / fase.npc_total;
var intervalo;

if (progresso < 0.3){
    //show_debug_message("Bloco 1: spawn inicial (intervalo mais espaçado)");
    intervalo = intervalo_base * random_range(0.9, 1.2);
}
else if (progresso < 0.75){
    //show_debug_message("Bloco 2: spawn médio (intervalo mais rápido)");
    intervalo = intervalo_base * random_range(0.6, 0.9);
}
else if (progresso < 0.95){
    //show_debug_message("Bloco 3: spawn intenso (intervalo mínimo)");
    intervalo = intervalo_base * random_range(0.4, 0.7);
}
else{
    //show_debug_message("Bloco final: spawn fase final (intervalo variável)");
    intervalo = intervalo_base * random_range(0.8, 1.3);
}

// =============================
// 🎲 VERIFICA SPAWN DUPLO
var spawn_duplo = false;
if (progresso > 0.4 && npc_restantes > 1)
{
    var chance = lerp(5, fase.npc_spawn_duplo_chance, progresso);
    if (irandom(99) < chance)
        spawn_duplo = true;
}

if (spawn_duplo)
{
    //show_debug_message("Tentativa de SPAWN DUPLO...");
    var mesa = pegar_parada_livre("duplo"); // só pega mesas de 2 assentos
    if (mesa != noone)
    {
        spawn_npc("duplo", mesa);
        spawn_npc("duplo", mesa);
        //show_debug_message("SPAWN DUPLO ativado na mesa " + string(mesa));
    }
    else
    {
        //show_debug_message("Nenhuma mesa de 2 assentos disponível, spawn normal");
        spawn_npc("normal");
    }
}
else
{
    //show_debug_message("Spawn normal");
    spawn_npc("normal");
}

// =============================
// 🧠 MICRO PAUSA (variação aleatória)
if (irandom(100) < 15)
{
    intervalo += 40;
    //show_debug_message("Micro pausa aplicada (+40 frames)");
}

// =============================
// 🔁 REAGENDAR ALARM
if (npc_restantes > 0)
{
    alarm[0] = intervalo;
    //show_debug_message("Próximo spawn agendado em: " + string(intervalo) + " frames");
}
else
{
    show_debug_message("Todos NPCs spawnados!");
}

// =============================
// FUNÇÕES AUXILIARES
// =============================

function spawn_npc(tipo_spawn, mesa_alvo)
{
    //show_debug_message("Spawnando NPC do tipo: " + tipo_spawn);
    var parada;
	if (tipo_spawn == "duplo" && !is_undefined(mesa_alvo))
    {
        // pega um assento livre da mesa
        var assentos = mesa_alvo.subParadas;

        for (var i = 0; i < array_length(assentos); i++)
        {
            var a = assentos[i];

            if (instance_exists(a) && a.disponivel)
            {
                parada = a;
                break;
            }
        }
    }
    else {
        parada = pegar_parada_livre(tipo_spawn);

	//show_debug_message(parada.ehAssento)
	//show_debug_message(parada.area_x)
    if (parada == noone)
    {
        //show_debug_message("Nenhuma parada livre disponível para spawn de NPC");
        return;
    }

    var tipo = escolher_tipo_npc();
    var obj_npc = scr_get_obj_por_tipo_npc(tipo);

    var npc = instance_create_layer(507, 769, "npcs", obj_npc);

    npc.parada = parada;
    npc.visivel = true;
    parada.disponivel = false;
	//show_debug_message(parada.disponivel)
    parada.npcAtual = npc;

    npc.estado = ESTADO_NPC.INDO_PARADA;

    npc_restantes--;
    npc_vivos++;

    //show_debug_message("NPC spawnado. Restam " + string(npc_restantes) + " NPCs.");
}

// =============================
// Função: pegar_parada_livre(tipo_spawn)
// tipo_spawn = "normal" ou "duplo"
function pegar_parada_livre(tipo_spawn)
{
    var livres = [];

    with (obj_parada)
    {
        if (!disponivel) continue;

        if (tipo_spawn == "normal")
        {
            // Apenas paradas únicas ou mesas pequenas
            if (variante == TIPO_PARADA.UNICA && !ehAssento){
                array_push(livres, id);
			}
            else if (variante == TIPO_PARADA.MESA && array_length(subParadas) == 1){
				for (var i = 0; i < array_length(subParadas); i++)
				{
				    var assento = subParadas[i];

				    if (instance_exists(assento) && assento.disponivel)
				    {
				        array_push(livres, assento);
				    }
				}
			}
        }
        else if (tipo_spawn == "duplo")
		{
		    if (variante == TIPO_PARADA.MESA && array_length(subParadas) == 2)
		    {
		        var livres_count = 0;

		        for (var i = 0; i < array_length(subParadas); i++)
		        {
		            var assento = subParadas[i];

		            if (instance_exists(assento) && assento.disponivel)
		            {
		                livres_count++;
		            }
		        }

		        if (livres_count >= 2)
		        {
		            array_push(livres, id);
		        }
		    }
		}
	}

    if (array_length(livres) == 0) return noone;

    return livres[irandom(array_length(livres) - 1)];
}

// =============================
// Função: escolher_tipo_npc()
// Retorna tipo aleatório de NPC da fase
function escolher_tipo_npc()
{
    var lista = fase.npc_tipos;
    return lista[irandom(array_length(lista) - 1)];
}
}
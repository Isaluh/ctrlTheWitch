// 🚫 Se não estiver na fase, não faz nada
if (global.estado_atual_jogo != ESTADO_JOGO.FASE)
{
    // opcional: reagendar pra checar depois
	alarm[0] = 30;
    exit;
}

if (npc_restantes <= 0 || global.estado_fase.spawn_encerrado)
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
    if (irandom(50) < chance){
		spawn_duplo = true;
		show_debug_message("SPAWN DUPLO")
	}
        
}

if (spawn_duplo)
{
	var tipo = escolher_tipo_npc_sem_entregador();
	var obj_npc = scr_get_obj_por_tipo_npc(tipo);

    //show_debug_message("Tentativa de SPAWN DUPLO...");
    var mesa = pegar_parada_livre("duplo", obj_npc); // só pega mesas de 2 assentos
    if (mesa != noone)
    {
        spawn_npc("duplo", obj_npc, mesa);
        spawn_npc("duplo", obj_npc, mesa);
        //show_debug_message("SPAWN DUPLO ativado na mesa " + string(mesa));
    }
    else
    {
		tipo = escolher_tipo_npc();
	    obj_npc = scr_get_obj_por_tipo_npc(tipo);
        //show_debug_message("Nenhuma mesa de 2 assentos disponível, spawn normal");
        spawn_npc("normal", obj_npc);
    }
}
else
{
    //show_debug_message("Spawn normal");
	var tipo = escolher_tipo_npc();
	var obj_npc = scr_get_obj_por_tipo_npc(tipo);
    spawn_npc("normal", obj_npc);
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

// Retorna tipo aleatório de NPC da fase
function escolher_tipo_npc()
{
	var lista = fase.npc_tipos;
	return lista[irandom(array_length(lista) - 1)];
}

function escolher_tipo_npc_sem_entregador()
{
    var lista = fase.npc_tipos;
    var candidatos = [];

    for (var i = 0; i < array_length(lista); i++)
    {
        var tipo_candidato = lista[i];
        var obj_candidato = scr_get_obj_por_tipo_npc(tipo_candidato);

        if (obj_candidato != obj_entregador)
        {
            array_push(candidatos, tipo_candidato);
        }
    }

    // Não existe nenhum NPC que possa fazer duplo
    if (array_length(candidatos) == 0)
    {
        return noone;
    }

    return candidatos[irandom(array_length(candidatos) - 1)];
}

function pegar_parada_livre(tipo_spawn, obj_npc)
{
    var livres = [];
	var objeto_npc_spawn = obj_npc;

    with (obj_parada)
    {
        if (!disponivel) continue;

        if (tipo_spawn == "normal")
        {
			if(objeto_npc_spawn == obj_entregador && ehEntrega){
				array_push(livres, id);
			}else if (variante == TIPO_PARADA.UNICA && !ehAssento && !ehEntrega && objeto_npc_spawn != obj_entregador){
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

//function spawn_npc(tipo_spawn, obj_npc, mesa_alvo = undefined)
//{
//    //show_debug_message("Spawnando NPC do tipo: " + tipo_spawn);
//    var parada;
//	if (tipo_spawn == "duplo" && !is_undefined(mesa_alvo))
//    {
//        // pega um assento livre da mesa
//        var assentos = mesa_alvo.subParadas;

//        for (var i = 0; i < array_length(assentos); i++)
//        {
//            var a = assentos[i];

//            if (instance_exists(a) && a.disponivel)
//            {
//                parada = a;
//                break;
//            }
//        }
//    }
//    else {
//        parada = pegar_parada_livre(tipo_spawn, obj_npc);

//		if (parada == noone && obj_npc == obj_entregador)
//		{
//		    show_debug_message(
//		        "Entregador sem parada de entrega. Trocando NPC."
//		    );


//		    var tipo_substituto =
//		        escolher_tipo_npc_sem_entregador();


//		    // Existe outro tipo de NPC disponível
//		    if (tipo_substituto != noone)
//		    {
//		        obj_npc =
//		            scr_get_obj_por_tipo_npc(
//		                tipo_substituto
//		            );


//		        parada =
//		            pegar_parada_livre(
//		                "normal",
//		                obj_npc
//		            );


//		        show_debug_message(
//		            "Entregador substituído por outro NPC."
//		        );
//		    }
//		}

//	    if (parada == noone)
//	    {
//	        return;
//	    }

//	    var npc = instance_create_layer(0, 0, "npcs", obj_npc);
//		npc.x = npc.spawn_x
//		npc.y = npc.spawn_y
	
//	    npc.parada = parada;
//	    npc.visivel = true;
//	    parada.disponivel = false;
//	    parada.npcAtual = npc;
	
//		if (parada.ehAssento)
//		{
//		    parada.paradaPai.disponivel = false;
//		}

//	    npc.estado = ESTADO_NPC.INDO_PARADA;

//	    npc_restantes--;
//	    npc_vivos++;

//	    //show_debug_message("NPC spawnado. Restam " + string(npc_restantes) + " NPCs.");
//	}
//}

function spawn_npc(tipo_spawn, obj_npc, mesa_alvo = undefined)
{
    var parada = noone;


    // =========================================================
    // DESCOBRIR PARADA
    // =========================================================

    if (tipo_spawn == "duplo" && !is_undefined(mesa_alvo))
    {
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
    else
    {
        parada = pegar_parada_livre(
            "normal",
            obj_npc
        );


        // -----------------------------------------------------
        // ENTREGADOR SEM PARADA
        // -----------------------------------------------------

        if (parada == noone && obj_npc == obj_entregador)
        {
            show_debug_message(
                "Entregador sem parada. Trocando tipo."
            );


            var tipo_substituto =
                escolher_tipo_npc_sem_entregador();


            if (tipo_substituto != noone)
            {
                obj_npc =
                    scr_get_obj_por_tipo_npc(
                        tipo_substituto
                    );


                parada =
                    pegar_parada_livre(
                        "normal",
                        obj_npc
                    );
            }
        }
    }


    // =========================================================
    // SEM PARADA → NÃO SPAWNA
    // =========================================================

    if (parada == noone)
    {
        show_debug_message(
            "Não existe parada disponível."
        );

        return;
    }


    // =========================================================
    // CRIAR NPC
    // =========================================================

    var npc =
        instance_create_layer(
            0,
            0,
            "npcs",
            obj_npc
        );


    npc.x = npc.spawn_x;
    npc.y = npc.spawn_y;

    npc.parada = parada;
    npc.visivel = true;


    // =========================================================
    // OCUPAR PARADA
    // =========================================================

    parada.disponivel = false;
    parada.npcAtual = npc;


    if (parada.ehAssento)
    {
        parada.paradaPai.disponivel = false;
    }


    // =========================================================
    // ESTADO
    // =========================================================

    npc.estado =
        ESTADO_NPC.INDO_PARADA;


    // =========================================================
    // CONTADORES
    // =========================================================

    npc_restantes--;
    npc_vivos++;


    show_debug_message(
        "NPC spawnado: "
        + string(obj_npc)
        + " | Restam: "
        + string(npc_restantes)
    );
}

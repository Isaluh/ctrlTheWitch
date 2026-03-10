//spawn_delay = 300; // frames (2 segundos)
//alarm[0] = spawn_delay;

fase = global.fases[global.fase_atual]; // pega os dados da fase atual

// estado dinâmico dos NPCs
npc_restantes = fase.npc_total;
npc_vivos = 0;

spawn_ativo = false;
// dispara o primeiro spawn usando o Alarm
// início da fase = progresso 0 → blocos iniciais do ritmo
//alarm[0] = irandom_range(90, 120); // mesma faixa inicial do bloco 1 do Alarm
event_inherited();

if (variante == TIPO_PARADA.MESA && area_aprox != 80) {
	area_aprox = 80;
}

if (ehAssento && paradaPai == noone && idMesaPai != noone) {
    
    // Procura a mesa com id correspondente
    with (obj_parada) {
        if (variante == TIPO_PARADA.MESA && idMesa == other.idMesaPai) {
            
            // Seta a mesa como "pai" da parada
            other.paradaPai = id;
            
            // Adiciona este assento na lista de subParadas da mesa
            array_push(subParadas, other.id);
			//show_debug_message("Assento " + string(other.id) + " associado à mesa " + string(id));
            //show_debug_message("SubParadas da mesa " + string(id) + ": " + string(array_length(subParadas)));
        }
    }
}

if (npcAtual != noone && instance_exists(npcAtual)) 
{
	switch(npcAtual.estado){
		case ESTADO_NPC.ESPERANDO_PEDIDO:
			if (!ehAssento && !palavra.visivel) 
		    {
		        var palavra_base = scr_pegar_palavra();
		        if (palavra_base != "")
		        {
					palavra.original = palavra_base
		            var palavra_final = npcAtual.regra.modificar_palavra(palavra_base);
		            palavra.texto = palavra_final;
		            palavra.visivel = true;
		        }
				var pedido_gerado = noone
				if(global.fase_atual >= 4){
					//se for entregador colocar dento de obj_saco
					pedido_gerado = scr_pegar_pedido(global.fase_atual, 1, 3);
				}else{
					//se for entregador colocar dento de obj_saco
					pedido_gerado = scr_pegar_pedido(global.fase_atual, 1, 2);
				}

				if (npcAtual.variante == TIPO_NPC.HUMANO_ENTREGADOR) {
				    array_insert(pedido_gerado, 0, scr_itens_extras(TIPO_EXTRA_ITEM.SACO));
				}
				
				pedido.itens = pedido_gerado;
				pedido.visivel = true;
				balao.visivel = true;
				with(obj_interacao){
					verificar_pedido_inventario()
				}
		    }
		    else if (ehAssento && paradaPai != noone && !paradaPai.palavra.visivel) 
		    {
				var mesa_pronta = true;

			    // Verifica se TODOS os assentos da mesa possuem NPC
			    for (var i = 0; i < array_length(paradaPai.subParadas); i++)
			    {
			        var assento = paradaPai.subParadas[i];

			        if (!instance_exists(assento) || assento.npcAtual == noone)
			        {
			            mesa_pronta = false;
			            break;
			        }
			    }

			    // Se ainda falta algum NPC sentar, não faz nada
			    if (!mesa_pronta)
			        exit;
				
		        var palavra_base = scr_pegar_palavra();
		        if (palavra_base != "")
		        {
		            var palavra_final = npcAtual.regra.modificar_palavra(palavra_base);
		            paradaPai.palavra.texto = palavra_final;
		            paradaPai.palavra.visivel = true;
		        }
				var pedido_gerado = noone
				if(global.fase_atual >= 4){
					pedido_gerado = scr_pegar_pedido(global.fase_atual, 3, 4);
				}else{
					pedido_gerado = scr_pegar_pedido(global.fase_atual, 2, 3);
				}
				paradaPai.pedido.itens = pedido_gerado;
				paradaPai.pedido.visivel = true;
				paradaPai.balao.visivel = true;
				with(obj_interacao){
					verificar_pedido_inventario()
				}
		    }
		break
		
		case ESTADO_NPC.INDO_CAIXA:
			var p = noone
			if(!ehAssento && palavra.texto != ""){
				p = id
			}
			else if(ehAssento && paradaPai.palavra.texto != ""){
				p = paradaPai
			}

			if(p != noone){
				//show_debug_message("indo caixa")
				scr_devolver_palavra(p.palavra.original)
				p.palavra.original = ""
				p.palavra.texto = ""
				p.palavra.visivel = false
				p.palavra.bloqueada = true
				p.balao.visivel = false
				p.pedido.visivel = false
				p.pedido.itens = []
				p.disponivel = true
				p.npcAtual = noone
				npcAtual = noone
			}
		break
		
		case ESTADO_NPC.SAINDO:
			p = noone
			if(!ehAssento && palavra.texto != ""){
				p = id
			}
			else if(ehAssento && paradaPai.palavra.texto != ""){
				p = paradaPai
			}

			if(p != noone){
				//show_debug_message("saindo")
				scr_devolver_palavra(p.palavra.original)
				p.palavra.original = ""
				p.palavra.texto = ""
				p.palavra.visivel = false
				p.palavra.bloqueada = true
				p.balao.visivel = false
				p.pedido.visivel = false
				p.pedido.itens = []
				p.disponivel = true
				p.npcAtual = noone
				npcAtual = noone
			}
		break
	}
    
}
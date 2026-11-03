function scr_melhorias() {
    global.melhorias = ds_list_create();

    ds_list_add(global.melhorias, {
        nome: "Inventário",
        descricao: "Aumenta mais 1 slot no seu inventário.",
        custo: 3
    });
	
	ds_list_add(global.melhorias, {
        nome: "Pacote",
        descricao: "Libera mais um pacote para empacotar entregas.",
        custo: 5
    });

    ds_list_add(global.melhorias, {
        nome: "Caldeirão",
        descricao: "Aumenta a velocidade de preparo das poções em 5%.",
        custo: 6
    });
	
	ds_list_add(global.melhorias, {
        nome: "Decoração",
        descricao: "Aumenta em 15% a paciência de todos os clientes.",
        custo: 10
    });
	
	ds_list_add(global.melhorias, {
        nome: "Gorjeta",
        descricao: "Desbloqueia um bônus adicional no pagamento pelos clientes",
        custo: 15
    });
}
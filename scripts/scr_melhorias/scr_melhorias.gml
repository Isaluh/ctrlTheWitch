function scr_melhorias() {
    global.melhorias = ds_list_create();

    ds_list_add(global.melhorias, {
        nome: "Inventário",
        descricao: "Aumenta mais 1 slot no seu inventário.",
        custo: 3
    });

    ds_list_add(global.melhorias, {
        nome: "Caldeirão",
        descricao: "Aumenta a velocidade de preparo das poções em 10%.",
        custo: 5
    });
}
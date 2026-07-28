function scr_descricao_inicio_fase(_fase)
{
    var descricoes = [
        "Conheça a bruxinha Lis e a sua cabana.",
        "Toda descoberta atrai olhares... e nem sempre dos vivos.",
        "Voltou para mais uma? Talvez essa não seja a melhor hora.",
        "A cabana começa a revelar seu verdadeiro potencial.",
        "A linha entre a sorte e o azar é mais tênue do que parece.",
        "Cuidado com encantamentos em noite de lua cheia.",
        "A floresta esconde mistérios ancestrais.",
        " Nem toda essência salva. Algumas despertam a sede.",
        "O abismo olha de volta.",
        "Os limites da magia desapareceram. Tudo pode acontecer.",
        "Mesmo uma bruxa poderosa, tem dificuldades em enfrentar seus erros."
    ];

    return {
        titulo: (_fase == 10) ? "Fase Bônus" : "Fase " + string(_fase + 1),
        descricao: descricoes[_fase],
        objetivo: global.fases[_fase].mana_objetivo
    };
}
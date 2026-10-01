
if (!variable_global_exists("fonte"))
{
    global.fonte = fnt_primaria;
}

info_introducao = ds_list_create();

ds_list_add(info_introducao,

    {
        texto: "CTRL THE WITCH",
        x: 0.5,
        y: 0.25,
        align: fa_center,
        variacao: TIPO_FONTE.TITULO
    },

    {
        texto: "Desenvolvido como Trabalho de Conclusão de Curso (TCC),",
        x: 0.5,
        y: 0.40,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Ctrl The Witch é um jogo educacional criado para estimular",
        x: 0.5,
        y: 0.45,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "e aprimorar habilidades de digitação de forma divertida e interativa.",
        x: 0.5,
        y: 0.50,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Assuma o papel de uma bruxa comerciante, atenda criaturas mágicas,",
        x: 0.5,
        y: 0.60,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "prepare itens e enfrente desafios usando o teclado.",
        x: 0.5,
        y: 0.65,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    }

);
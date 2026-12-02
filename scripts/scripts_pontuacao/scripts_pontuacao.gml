function adicionar_pontos(_pos_x, _pos_y) {
    if (instance_exists(obj_gerenciador)) {
        // Pega o combo atual
        var _mult = obj_gerenciador.combo_mult;
        var _fichas = obj_gerenciador.fichas_base;
        
        // Calcula os pontos da rodada (Fichas x Multiplicador)
        var _pontos_ganhos = _fichas * _mult;
        
        // Soma na pontuação global do jogo
        obj_gerenciador.pontos_totais += _pontos_ganhos;
        
        // Cria o texto flutuante (Ex: +3 PONTOS (Combo!))
        var _string_texto = "+" + string(_pontos_ganhos) + " PONTOS";
        if (_mult > 1) {
            _string_texto += " (x" + string(_mult) + " Combo!)";
        }
        
        // Aumenta o combo para a próxima pergunta, travando no MÁXIMO em 5
        obj_gerenciador.combo_mult = min(obj_gerenciador.combo_mult + 1, 5);
        
        // Cria a animação do texto flutuando na tela
        var _pop = instance_create_depth(_pos_x, _pos_y - 15, -1000, obj_pontos_pop);
        _pop.texto = _string_texto;
        
        // Se o combo estiver no máximo (x5), o texto fica amarelo para dar destaque!
        if (_mult == 5) {
            _pop.cor = c_yellow;
        } else {
            _pop.cor = c_lime;
        }
        _pop.escala = 0.2;
    }
}

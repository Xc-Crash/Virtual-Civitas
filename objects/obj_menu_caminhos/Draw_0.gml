// ============================================================================
// CONFIGURAÇÕES DE RESOLUÇÃO (1366 x 768)
// ============================================================================
var _cx = 1366 / 2; // 683 (Centro Horizontal)
var _cy = 768 / 2;  // 384 (Centro Vertical)

// Mantém a pixel art nítida (fundo, NPC, botão e caixa)
gpu_set_texfilter(false);

// Recria a variável local para o texto
var _texto_completo = "";
if (estado_atual == "intro") {
    _texto_completo = dialogos_intro[frase_atual];
} else if (estado_atual == "menu") {
    _texto_completo = opcoes_caminho[caminho_selecionado].desc;
}


// ============================================================================
// 1. DESENHAR O NPC PROPORCIONAL NO CENTRO
// ============================================================================
var _escala_npc = 3.5;

draw_sprite_ext(spr_npc_idle, image_index, _cx, _cy - 20, _escala_npc, _escala_npc, 0, c_white, 1);


// ============================================================================
// 2. DESENHAR O BOTÃO DO DESTINO COM SPRITE (Apenas no estado "menu")
// ============================================================================
if (estado_atual == "menu") {
    var _painel_direita_x = 1366 - 250; // 1116
    var _opcao_y = _cy - 20;
    
    var _btn_w = 260;
    var _btn_h = 60;
    
    // Captura a posição atual do mouse (suporta Mobile e PC)
    var _mx = (MOBILE) ? device_mouse_x(0) : mouse_x;
    var _my = (MOBILE) ? device_mouse_y(0) : mouse_y;
    
    // Checa se o mouse está flutuando por cima do botão
    var _mouse_em_cima = (
        _mx >= _painel_direita_x - (_btn_w / 2) && _mx <= _painel_direita_x + (_btn_w / 2) &&
        _my >= _opcao_y - (_btn_h / 2)          && _my <= _opcao_y + (_btn_h / 2)
    );
    
    // Quadro 0 = normal | Quadro 1 = selecionado (hover)
    var _frame_btn = _mouse_em_cima ? 1 : 0;
    
    // Desenha o sprite do botão (escala 5x)
    draw_sprite_ext(Spr_btn_quiz, _frame_btn, _painel_direita_x, _opcao_y, 5, 5, 0, c_white, 1);
    
    // Desenha o TEXTO centralizado em branco
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    
    var _txt = _mouse_em_cima
        ? "> " + opcoes_caminho[caminho_selecionado].nome + " <"
        : opcoes_caminho[caminho_selecionado].nome;
        
    draw_text_transformed(_painel_direita_x, _opcao_y, _txt, 1.2, 1.2, 0);
}


// ============================================================================
// 3. DESENHAR A CAIXA DE DIÁLOGO COM SPRITE (Na Parte Inferior)
// ============================================================================
var _caixa_w = 850;
var _caixa_h = 140;
var _caixa_x = _cx - (_caixa_w / 2);
var _caixa_y = 768 - _caixa_h - 50;

// Desenha o sprite da caixa de diálogo (Origem: Superior Esquerdo, escala 5x)
draw_sprite_ext(Spr_caixa_dialogo, 0, _caixa_x, _caixa_y, 5, 5, 0, c_white, 1);

// Renderiza o texto na cor #1062ad
draw_set_color(make_color_rgb(16, 98, 173));
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text_ext(_caixa_x + 35, _caixa_y + 35, texto_exibido, 26, _caixa_w - 70);


// ============================================================================
// 4. INDICADORES DE COMANDO (Baseado na plataforma)
// ============================================================================
if (char_index >= string_length(_texto_completo)) {
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);
    draw_set_color(c_yellow);
    
    var _acao_texto = (MOBILE) ? "Toque na tela" : "Clique";
    var _aviso_x = _caixa_x + _caixa_w - 35;
    var _aviso_y = _caixa_y + _caixa_h - 24; // Aumente o 24 para subir mais ainda
    
    if (estado_atual == "intro") {
        draw_text(_aviso_x, _aviso_y, _acao_texto + " para Avançar >>");
    } else {
        draw_text(_aviso_x, _aviso_y, _acao_texto + " para Confirmar");
    }
}
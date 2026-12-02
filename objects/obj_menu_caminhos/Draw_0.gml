// ============================================================================
// CONFIGURAÇÕES DE RESOLUÇÃO (1366 x 768)
// ============================================================================
var _cx = 1366 / 2; // 683 (Centro Horizontal)
var _cy = 768 / 2;  // 384 (Centro Vertical)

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

gpu_set_texfilter(false);
draw_sprite_ext(spr_npc_idle, image_index, _cx, _cy - 20, _escala_npc, _escala_npc, 0, c_white, 1);
gpu_set_texfilter(true);


// ============================================================================
// 2. DESENHAR O BOTÃO DO DESTINO COM EFEITO SELEÇÃO (Apenas no estado "menu")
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
    var _mouse_em_cima = (_mx >= _painel_direita_x - (_btn_w/2) && _mx <= _painel_direita_x + (_btn_w/2) &&
                          _my >= _opcao_y - (_btn_h/2) && _my <= _opcao_y + (_btn_h/2));
    
    // Se o mouse estiver em cima, pinta com um azul mais claro, senão mantém o azul escuro
    var _cor_fundo = _mouse_em_cima ? make_color_rgb(60, 80, 120) : make_color_rgb(40, 50, 75);
    var _cor_texto = _mouse_em_cima ? c_yellow : c_white;
    
    // Desenha o FUNDO do botão
    draw_set_color(_cor_fundo);
    draw_rectangle(_painel_direita_x - (_btn_w/2), _opcao_y - (_btn_h/2), _painel_direita_x + (_btn_w/2), _opcao_y + (_btn_h/2), false);
    
    // Desenha a BORDA do botão
    draw_set_color(c_white);
    draw_rectangle(_painel_direita_x - (_btn_w/2), _opcao_y - (_btn_h/2), _painel_direita_x + (_btn_w/2), _opcao_y + (_btn_h/2), true);
    
    // Desenha o TEXTO centralizado
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(_cor_texto);
    
    // Adiciona setas visuais ao texto apenas se o mouse estiver em cima
    var _txt = _mouse_em_cima ? "> " + opcoes_caminho[caminho_selecionado].nome + " <" : opcoes_caminho[caminho_selecionado].nome;
    draw_text_transformed(_painel_direita_x, _opcao_y, _txt, 1.2, 1.2, 0);
}
// ============================================================================
// 3. DESENHAR A CAIXA DE DIÁLOGO PROPORCIONAL (Na Parte Inferior)
// ============================================================================
var _caixa_w = 850;  
var _caixa_h = 140;  
var _caixa_x = _cx - (_caixa_w / 2);
var _caixa_y = 768 - _caixa_h - 50; 

// Fundo e borda da caixa de texto
draw_set_color(c_black);
draw_rectangle(_caixa_x, _caixa_y, _caixa_x + _caixa_w, _caixa_y + _caixa_h, false);
draw_set_color(c_white);
draw_rectangle(_caixa_x, _caixa_y, _caixa_x + _caixa_w, _caixa_y + _caixa_h, true);

// Renderiza o texto
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text_ext(_caixa_x + 35, _caixa_y + 35, texto_exibido, 26, _caixa_w - 70);


// ============================================================================
// 4. INDICADORES DE COMANDO (Baseado na plataforma)
// ============================================================================
if (char_index >= string_length(_texto_completo)) {
    draw_set_halign(fa_right);
    draw_set_color(c_yellow);
    
    // Adapta o texto na tela dependendo de estar no celular ou PC
    var _acao_texto = (MOBILE) ? "Toque na tela" : "Clique";
    
    if (estado_atual == "intro") {
        draw_text(1366 - 280, _caixa_y + _caixa_h - 30, _acao_texto + " para Avançar >>");
    } else {
        draw_text(1366 - 280, _caixa_y + _caixa_h - 30, _acao_texto + " para Confirmar");
    }
}

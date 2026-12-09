// ============================================================
// PALETA DO MENU E BOTÕES
// ============================================================
gpu_set_texfilter(false);
draw_set_font(fnt_balatro_16bit);

var _cor_fundo_ui    = make_color_rgb(236, 240, 246); // Fundo claro dos botões/diálogo
var _cor_azul_texto  = make_color_rgb(16, 98, 173);   // #1062ad (azul principal)
var _cor_azul_borda  = make_color_rgb(10, 26, 66);    // Contorno azul-marinho escuro
var _cor_azul_relevo = make_color_rgb(22, 82, 160);   // Faixa azul de sombra na base
var _cor_azul_suave  = make_color_rgb(90, 112, 145);  // Rótulos secundários
var _cor_verde_ui    = make_color_rgb(20, 140, 70);   // Verde com contraste no fundo claro
var _cor_vermelho_ui = make_color_rgb(205, 45, 55);   // Vermelho com contraste no fundo claro
var _cor_ouro_ui     = make_color_rgb(195, 128, 0);   // Dourado com contraste no fundo claro

// ============================================================
// 1. PAINEL DE PONTUAÇÃO (TOPO ESQUERDO)
// ============================================================
var _panel_x = 20;
var _panel_y = 16;
var _panel_w = 265;
var _panel_h = 122;

// Moldura estilo pixel art (contorno marinho + relevo azul + miolo claro)
draw_set_color(_cor_azul_borda);
draw_rectangle(_panel_x, _panel_y, _panel_x + _panel_w, _panel_y + _panel_h, false);

draw_set_color(_cor_azul_relevo);
draw_rectangle(_panel_x + 4, _panel_y + 4, _panel_x + _panel_w - 4, _panel_y + _panel_h - 4, false);

draw_set_color(_cor_fundo_ui);
draw_rectangle(_panel_x + 4, _panel_y + 4, _panel_x + _panel_w - 4, _panel_y + _panel_h - 10, false);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

// Linha 1: Rótulo
draw_set_color(_cor_azul_suave);
draw_text_transformed(_panel_x + 14, _panel_y + 10, "PONTUAÇÃO DESEJADA", 0.6, 0.6, 0);

// Linha 2: Meta
draw_set_color(_cor_vermelho_ui);
draw_text_transformed(_panel_x + 14, _panel_y + 28, string(meta_pontos), 0.95, 0.95, 0);

// Linha 3: Obtido
draw_set_color(_cor_azul_texto);
draw_text_transformed(_panel_x + 14, _panel_y + 62, "OBTIDO: " + string(pontos_totais), 0.75, 0.75, 0);

// Linha 4: Multiplicador
if (combo_mult == 5) {
    draw_set_color(_cor_ouro_ui);
    draw_text_transformed(_panel_x + 14, _panel_y + 88, "MULT: x5 (MÁXIMO!)", 0.7, 0.7, 0);
} else if (combo_mult > 1) {
    draw_set_color(_cor_verde_ui);
    draw_text_transformed(_panel_x + 14, _panel_y + 88, "MULT: x" + string(combo_mult), 0.7, 0.7, 0);
} else {
    draw_set_color(_cor_azul_suave);
    draw_text_transformed(_panel_x + 14, _panel_y + 88, "MULT: x1", 0.7, 0.7, 0);
}

// ============================================================
// 2. PERGUNTA (CENTRALIZADA SOBRE A MESA)
// ============================================================
if (current_question != noone && game_state != "game_over" && game_state != "victory") {
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    
    var _perg_y = 152;
    var _perg_max_w = room_width - 160;
    
    // Sombra escura para destacar sobre o fundo marrom da mesa
    draw_set_color(_cor_azul_borda);
    draw_text_ext(room_width / 2 + 2, _perg_y + 2, current_question.text, 34, _perg_max_w);
    
    draw_set_color(_cor_fundo_ui);
    draw_text_ext(room_width / 2, _perg_y, current_question.text, 34, _perg_max_w);
}

// ============================================================
// 3. TELA DE RESULTADO (EXPLICAÇÃO + BOTÃO CONTINUAR)
// ============================================================
if (game_state == "showing_result") {
    var _box_w = 960;
    var _box_h = 265;
    var _box_x = (room_width - _box_w) / 2;
    var _box_y = 245;
    
    // Adapta c_lime / c_red para tons mais escuros e legíveis no fundo claro
    var _cor_status = _cor_azul_texto;
    if (feedback_color == c_lime || feedback_color == c_green) {
        _cor_status = _cor_verde_ui;
    } else if (feedback_color == c_red) {
        _cor_status = _cor_vermelho_ui;
    }
    
    // Caixa estilo pixel art (contorno marinho + relevo na cor do acerto/erro + miolo claro)
    draw_set_color(_cor_azul_borda);
    draw_rectangle(_box_x, _box_y, _box_x + _box_w, _box_y + _box_h, false);
    
    draw_set_color(_cor_status);
    draw_rectangle(_box_x + 5, _box_y + 5, _box_x + _box_w - 5, _box_y + _box_h - 5, false);
    
    draw_set_color(_cor_fundo_ui);
    draw_rectangle(_box_x + 5, _box_y + 5, _box_x + _box_w - 5, _box_y + _box_h - 13, false);
    
    // Título: ACERTOU / ERROU
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    draw_text_transformed_color(
        room_width / 2, _box_y + 42, feedback_text,
        1.5, 1.5, 0, _cor_status, _cor_status, _cor_status, _cor_status, 1
    );
    
    // Subtítulo: EXPLICAÇÃO
    draw_set_valign(fa_top);
    draw_set_color(_cor_ouro_ui);
    draw_text_transformed(room_width / 2, _box_y + 78, "EXPLICAÇÃO", 0.8, 0.8, 0);
    
    // Texto da explicação em #1062ad (igual à caixa de diálogo)
    draw_set_color(_cor_azul_texto);
    draw_text_ext(room_width / 2, _box_y + 112, feedback_explanation, 30, _box_w - 100);
    
    // Botão CONTINUAR (estilo Spr_btn_jogar)
    var _button_w = 320;
    var _button_h = 68;
    var _button_x = (room_width - _button_w) / 2;
    var _button_y = 535;
    
    draw_set_color(_cor_azul_borda);
    draw_rectangle(_button_x, _button_y, _button_x + _button_w, _button_y + _button_h, false);
    
    draw_set_color(_cor_azul_relevo);
    draw_rectangle(_button_x + 4, _button_y + 4, _button_x + _button_w - 4, _button_y + _button_h - 4, false);
    
    draw_set_color(_cor_fundo_ui);
    draw_rectangle(_button_x + 4, _button_y + 4, _button_x + _button_w - 4, _button_y + _button_h - 12, false);
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(_cor_azul_texto);
    draw_text_transformed(room_width / 2, _button_y + (_button_h / 2) - 3, "CONTINUAR", 1.0, 1.0, 0);
}

// ============================================================
// 4. TELAS FINAIS (VITÓRIA E GAME OVER)
// ============================================================
if (game_state == "victory" || game_state == "game_over") {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    var _titulo_y = 220;
    var _cor_titulo = (game_state == "victory") ? c_gold : make_color_rgb(255, 95, 95);
    var _escala_titulo = (game_state == "victory") ? 1.7 : 2.2;
    
    // Título principal com sombra
    draw_text_transformed_color(
        room_width / 2 + 3, _titulo_y + 3, feedback_text,
        _escala_titulo, _escala_titulo, 0, _cor_azul_borda, _cor_azul_borda, _cor_azul_borda, _cor_azul_borda, 0.85
    );
    draw_text_transformed_color(
        room_width / 2, _titulo_y, feedback_text,
        _escala_titulo, _escala_titulo, 0, _cor_titulo, _cor_titulo, _cor_titulo, _cor_titulo, 1
    );
    
    // Botão REINICIAR (estilo Spr_btn_jogar)
    var _restart_w = 380;
    var _restart_h = 70;
    var _restart_x = (room_width - _restart_w) / 2;
    var _restart_y = 480;
    
    draw_set_color(_cor_azul_borda);
    draw_rectangle(_restart_x, _restart_y, _restart_x + _restart_w, _restart_y + _restart_h, false);
    
    draw_set_color(_cor_azul_relevo);
    draw_rectangle(_restart_x + 4, _restart_y + 4, _restart_x + _restart_w - 4, _restart_y + _restart_h - 4, false);
    
    draw_set_color(_cor_fundo_ui);
    draw_rectangle(_restart_x + 4, _restart_y + 4, _restart_x + _restart_w - 4, _restart_y + _restart_h - 12, false);
    
    draw_set_color(_cor_azul_texto);
    var _txt_btn = MOBILE ? "TOQUE PARA REINICIAR" : "REINICIAR (OU TECLA R)";
    draw_text_transformed(room_width / 2, _restart_y + (_restart_h / 2) - 3, _txt_btn, 0.85, 0.85, 0);
    
    // Crédito
    draw_set_color(_cor_fundo_ui);
    draw_text_transformed(room_width / 2, _restart_y + 105, "Jogo desenvolvido por Ian", 0.7, 0.7, 0);
}
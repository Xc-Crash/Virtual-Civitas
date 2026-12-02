// ============================================================
// OBJ_GERENCIADOR - DRAW EVENT
// ============================================================


// ============================================================
// FONTE DO HUD
// ============================================================

draw_set_font(fnt_balatro_16bit);


// ============================================================
// 1. DESENHA A PERGUNTA NO TOPO
// ============================================================

if (
    current_question != noone
    && game_state != "game_over"
    && game_state != "victory"
) {
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    
    draw_text_transformed(
        room_width / 2,
        60,
        current_question.text,
        1.0,
        1.0,
        0
    );
}


// ============================================================
// 2. PAINEL DE PONTUAÇÃO
// ============================================================

var _panel_x = 20;
var _panel_y = 20;


// ------------------------------------------------------------
// Fundo
// ------------------------------------------------------------

draw_set_color(c_dkgray);
draw_set_alpha(0.8);

draw_roundrect(
    _panel_x,
    _panel_y,
    _panel_x + 220,
    _panel_y + 90,
    false
);

draw_set_alpha(1.0);


// ------------------------------------------------------------
// Borda
// ------------------------------------------------------------

draw_set_color(c_white);

draw_roundrect(
    _panel_x,
    _panel_y,
    _panel_x + 220,
    _panel_y + 90,
    true
);


// ------------------------------------------------------------
// Rótulo da Meta
// ------------------------------------------------------------

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_color(c_ltgray);

draw_text_transformed(
    _panel_x + 10,
    _panel_y + 8,
    "PONTUAÇÃO DESEJADA",
    0.6,
    0.6,
    0
);


// ------------------------------------------------------------
// Valor da Meta
// ------------------------------------------------------------

draw_set_color(
    make_color_rgb(255, 75, 75)
);

draw_text_transformed(
    _panel_x + 10,
    _panel_y + 22,
    string(meta_pontos),
    1.0,
    1.0,
    0
);


// ------------------------------------------------------------
// Pontuação Atual
// ------------------------------------------------------------

draw_set_color(c_white);

draw_text_transformed(
    _panel_x + 10,
    _panel_y + 45,
    "OBTIDO: " + string(pontos_totais),
    0.8,
    0.8,
    0
);


// ------------------------------------------------------------
// Multiplicador
// ------------------------------------------------------------

if (combo_mult == 5) {
    
    draw_set_color(c_yellow);
    
    draw_text_transformed(
        _panel_x + 10,
        _panel_y + 68,
        "MULT: x5 (MÁXIMO!)",
        0.7,
        0.7,
        0
    );
    
}
else if (combo_mult > 1) {
    
    draw_set_color(c_lime);
    
    draw_text_transformed(
        _panel_x + 10,
        _panel_y + 68,
        "MULT: x" + string(combo_mult),
        0.7,
        0.7,
        0
    );
    
}
else {
    
    draw_set_color(c_gray);
    
    draw_text_transformed(
        _panel_x + 10,
        _panel_y + 68,
        "MULT: x1",
        0.7,
        0.7,
        0
    );
}


// ============================================================
// 3. TELA DE RESULTADO
// ============================================================

if (game_state == "showing_result") {
    
    // --------------------------------------------------------
    // Painel da explicação
    // --------------------------------------------------------
    
    var _box_w = 900;
    var _box_h = 260;
    
    var _box_x = (room_width - _box_w) / 2;
    var _box_y = 250;
    
    
    // --------------------------------------------------------
    // Fundo escuro
    // --------------------------------------------------------
    
    draw_set_color(c_dkgray);
    draw_set_alpha(0.95);
    
    draw_roundrect(
        _box_x,
        _box_y,
        _box_x + _box_w,
        _box_y + _box_h,
        false
    );
    
    draw_set_alpha(1.0);
    
    
    // --------------------------------------------------------
    // Borda
    // --------------------------------------------------------
    
    draw_set_color(feedback_color);
    
    draw_roundrect(
        _box_x,
        _box_y,
        _box_x + _box_w,
        _box_y + _box_h,
        true
    );
    
    
    // --------------------------------------------------------
    // Feedback
    // --------------------------------------------------------
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    
    // Sombra
    draw_text_transformed_color(
        room_width / 2 + 2,
        _box_y + 45 + 2,
        feedback_text,
        1.5,
        1.5,
        0,
        c_black,
        c_black,
        c_black,
        c_black,
        0.8
    );
    
    
    // Texto
    draw_text_transformed_color(
        room_width / 2,
        _box_y + 45,
        feedback_text,
        1.5,
        1.5,
        0,
        feedback_color,
        feedback_color,
        feedback_color,
        feedback_color,
        1
    );
    
    
    // --------------------------------------------------------
    // Título da explicação
    // --------------------------------------------------------
    
    draw_set_color(c_yellow);
    
    draw_text_transformed(
        room_width / 2,
        _box_y + 85,
        "EXPLICAÇÃO",
        0.8,
        0.8,
        0
    );
    
    
    // --------------------------------------------------------
    // Explicação
    // --------------------------------------------------------
    
    draw_set_color(c_white);
    
    draw_text_ext(
        room_width / 2,
        _box_y + 115,
        feedback_explanation,
        24,
        _box_w - 80
    );
}


// ============================================================
// 4. FEEDBACK DAS TELAS FINAIS
// ============================================================

if (
    feedback_text != ""
    && game_state != "showing_result"
) {
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    
    // ========================================================
    // VITÓRIA
    // ========================================================
    
    if (game_state == "victory") {
        
        // Sombra
        draw_text_transformed_color(
            room_width / 2 + 3,
            190 + 3,
            feedback_text,
            1.8,
            1.8,
            0,
            c_black,
            c_black,
            c_black,
            c_black,
            0.8
        );
        
        
        // Texto
        draw_text_transformed_color(
            room_width / 2,
            190,
            feedback_text,
            1.8,
            1.8,
            0,
            c_gold,
            c_gold,
            c_gold,
            c_gold,
            1
        );
    }
    
    
    // ========================================================
    // GAME OVER
    // ========================================================
    
    else if (game_state == "game_over") {
        
        // Sombra
        draw_text_transformed_color(
            room_width / 2 + 2,
            room_height / 2 + 2,
            feedback_text,
            2.5,
            2.5,
            0,
            c_black,
            c_black,
            c_black,
            c_black,
            0.7
        );
        
        
        // Texto
        draw_text_transformed_color(
            room_width / 2,
            room_height / 2,
            feedback_text,
            2.5,
            2.5,
            0,
            feedback_color,
            feedback_color,
            feedback_color,
            feedback_color,
            1
        );
    }
}


// ============================================================
// 5. BOTÃO CONTINUAR
// ============================================================

if (game_state == "showing_result") {
    
    var _button_w = 300;
    var _button_h = 60;
    
    var _button_x =
        (room_width - _button_w) / 2;
    
    var _button_y = 540;
    
    
    // --------------------------------------------------------
    // Fundo
    // --------------------------------------------------------
    
    draw_set_color(c_white);
    
    draw_roundrect(
        _button_x,
        _button_y,
        _button_x + _button_w,
        _button_y + _button_h,
        false
    );
    
    
    // --------------------------------------------------------
    // Texto
    // --------------------------------------------------------
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    draw_set_color(c_black);
    
    draw_text_transformed(
        room_width / 2,
        _button_y + (_button_h / 2),
        "CONTINUAR",
        1.0,
        1.0,
        0
    );
}


// ============================================================
// 6. TELA DE VITÓRIA
// ============================================================

if (game_state == "victory") {
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    
    // ========================================================
    // MOBILE
    // ========================================================
    
    if (MOBILE) {
        
        var _restart_w = 420;
        var _restart_h = 70;
        
        var _restart_x =
            (room_width - _restart_w) / 2;
        
        var _restart_y =
            (room_height / 2) + 100;
        
        
        // ----------------------------------------------------
        // Fundo do botão
        // ----------------------------------------------------
        
        draw_set_color(c_white);
        
        draw_roundrect(
            _restart_x,
            _restart_y,
            _restart_x + _restart_w,
            _restart_y + _restart_h,
            false
        );
        
        
        // ----------------------------------------------------
        // Texto do botão
        // ----------------------------------------------------
        
        draw_set_color(c_black);
        
        draw_text_transformed(
            room_width / 2,
            _restart_y + (_restart_h / 2),
            "CLIQUE NA TELA",
            1.0,
            1.0,
            0
        );
        
        
        // ----------------------------------------------------
        // Desenvolvedor
        // ----------------------------------------------------
        
        draw_set_color(c_gray);
        
        draw_text_transformed(
            room_width / 2,
            _restart_y + 95,
            "Jogo desenvolvido por Ian",
            0.7,
            0.7,
            0
        );
    }
    
    
    // ========================================================
    // PC
    // ========================================================
    
    else {
        
        // ----------------------------------------------------
        // Instrução
        // ----------------------------------------------------
        
        draw_set_color(c_white);
        
        draw_text_transformed(
            room_width / 2,
            (room_height / 2) + 120,
            "Pressione R para reiniciar o jogo",
            0.9,
            0.9,
            0
        );
        
        
        // ----------------------------------------------------
        // Desenvolvedor
        // ----------------------------------------------------
        
        draw_set_color(c_gray);
        
        draw_text_transformed(
            room_width / 2,
            (room_height / 2) + 165,
            "Jogo desenvolvido por Ian",
            0.7,
            0.7,
            0
        );
    }
}
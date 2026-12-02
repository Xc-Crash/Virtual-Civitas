// ============================================================
// OBJ_MENU - DRAW
// ============================================================

draw_set_font(fonte);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// ------------------------------------------------------------
// FUNDO
// ------------------------------------------------------------

draw_set_color(make_color_rgb(20, 20, 25));

draw_rectangle(
    0,
    0,
    room_width,
    room_height,
    false
);

// ------------------------------------------------------------
// TÍTULO
// ------------------------------------------------------------

draw_set_color(c_white);

draw_text_transformed(
    room_width / 2,
    180,
    "Virtual Civitas",
    2,
    2,
    0
);

// Subtítulo

draw_set_color(c_gray);

draw_text_transformed(
    room_width / 2,
    240,
    "QUIZ",
    1.2,
    1.2,
    0
);

// ------------------------------------------------------------
// OPÇÕES
// ------------------------------------------------------------

var _menu_x = room_width / 2;
var _menu_y = 360;
var _espaco = 80;

for (var i = 0; i < array_length(opcoes); i++) {
    
    var _y = _menu_y + (i * _espaco);
    
    // Fundo da opção selecionada
    if (i == menu_opcao) {
        
        draw_set_color(make_color_rgb(50, 50, 60));
        
        draw_rectangle(
            _menu_x - 180,
            _y - 35,
            _menu_x + 180,
            _y + 35,
            false
        );
        
        draw_set_color(c_lime);
        
    }
    else {
        draw_set_color(c_white);
    }
    
    draw_text(
        _menu_x,
        _y,
        opcoes[i]
    );
}

// ------------------------------------------------------------
// INSTRUÇÃO
// ------------------------------------------------------------

draw_set_color(c_gray);

if (MOBILE) {
    
    draw_text(
        room_width / 2,
        650,
        "TOQUE PARA SELECIONAR"
    );
    
}
else {
    
    draw_text(
        room_width / 2,
        650,
        "W / S OU SETAS  •  ENTER PARA SELECIONAR"
    );
}
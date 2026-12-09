gpu_set_texfilter(false); // Mantém os botões em pixel art nítidos

draw_set_font(fonte);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Obs: o retângulo escuro antigo foi removido para aparecer o fundo da camada Background da sala Menu

// --- TÍTULO (LOGO EM SPRITE) ---
var _escala_logo = 5; // Mesmo fator dos botões para manter os pixels iguais
draw_sprite_ext(
    Spr_logo_menu,
    0,
    room_width / 2,
    185, // Suba ou desça esse número para ajustar a altura
    _escala_logo,
    _escala_logo,
    0,
    c_white,
    1
);

// --- BOTÕES ---
for (var i = 0; i < array_length(botoes_sprites); i++) {
    var _y = menu_y + (i * espaco_y);
    var _frame = 0; // Normal
    
    if (i == menu_opcao) {
        if (confirmando) {
            _frame = 2; // Clicado
        } else if (!MOBILE) {
            _frame = 1; // Selecionado (hover/teclado no PC)
        }
    }
    
    draw_sprite_ext(
        botoes_sprites[i],
        _frame,
        menu_x,
        _y,
        escala_btn,
        escala_btn,
        0,
        c_white,
        1
    );
}

// --- INSTRUÇÃO ---
var _texto_guia = MOBILE
    ? "TOQUE EM UM BOTAO"
    : "W / S OU SETAS  |  ENTER PARA SELECIONAR";

// Sombra atrás do texto (ajuda muito na leitura)
draw_set_color(c_black);
draw_text(room_width / 2 + 2, 652, _texto_guia);

// Cor principal da legenda (troque por c_white, c_yellow ou make_color_rgb)
draw_set_color(c_white); // Ex: make_color_rgb(240, 245, 255) ou make_color_rgb(255, 220, 90)
draw_text(room_width / 2, 650, _texto_guia);
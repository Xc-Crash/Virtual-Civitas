menu_opcao = 0;

// Sprites dos botões (Quadro 0: normal | 1: selecionado | 2: clicado)
botoes_sprites = [
    Spr_btn_jogar,
    Spr_btn_sair
];

// Posição e escala dos botões (52x17 * 5 = 260x85 px na tela)
menu_x = room_width / 2;
menu_y = 380;
espaco_y = 110;
escala_btn = 5;

// Visual
fonte = fnt_balatro_16bit;

// Controle do estado "clicado"
confirmando = false;
timer_confirmar = 0;
mobile_touch_lock = false;

if (!audio_is_playing(Sd_Menu)) {
    audio_play_sound(Sd_Menu, 0, true);
}
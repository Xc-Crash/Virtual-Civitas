// Se já clicou/confirmou, espera alguns quadros mostrando o frame "clicado"
if (confirmando) {
    timer_confirmar--;
    
    if (timer_confirmar <= 0) {
        switch (menu_opcao) {
            case 0: // JOGAR
                audio_stop_sound(Sd_Menu);
                audio_play_sound(SD_Jogo, 0, true);
                room_goto(Room1);
            break;
            
            case 1: // SAIR
                game_end();
            break;
        }
    }
    exit;
}

var _up = false;
var _down = false;
var _confirm = false;

// --- INPUT DE TECLADO (PC) ---
if (!MOBILE) {
    _up = keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up);
    _down = keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down);
    _confirm = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
}

// --- NAVEGAÇÃO POR TECLADO ---
if (_up) {
    menu_opcao--;
    if (menu_opcao < 0) menu_opcao = array_length(botoes_sprites) - 1;
}

if (_down) {
    menu_opcao++;
    if (menu_opcao >= array_length(botoes_sprites)) menu_opcao = 0;
}

// --- MOUSE (PC) E TOQUE DIRETO NO BOTÃO (MOBILE) ---
var _mx = MOBILE ? device_mouse_x(0) : mouse_x;
var _my = MOBILE ? device_mouse_y(0) : mouse_y;

for (var i = 0; i < array_length(botoes_sprites); i++) {
    var _y = menu_y + (i * espaco_y);
    var _meia_larg = (sprite_get_width(botoes_sprites[i]) * escala_btn) / 2;
    var _meia_alt  = (sprite_get_height(botoes_sprites[i]) * escala_btn) / 2;
    
    var _em_cima = (
        _mx >= menu_x - _meia_larg && _mx <= menu_x + _meia_larg &&
        _my >= _y - _meia_alt      && _my <= _y + _meia_alt
    );
    
    if (_em_cima) {
        if (!MOBILE) {
            menu_opcao = i;
            if (mouse_check_button_pressed(mb_left)) {
                _confirm = true;
            }
        } else if (device_mouse_check_button_pressed(0, mb_left)) {
            menu_opcao = i;
            _confirm = true;
        }
    }
}

// --- DISPARAR CONFIRMAÇÃO ---
if (_confirm && !mobile_touch_lock) {
    mobile_touch_lock = true;
    confirmando = true;
    timer_confirmar = 8; // Tempo mostrando o quadro "clicado"
}

if (MOBILE && !device_mouse_check_button(0, mb_left)) {
    mobile_touch_lock = false;
}
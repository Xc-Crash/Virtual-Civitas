// ============================================================
// OBJ_MENU - STEP
// ============================================================

// ------------------------------------------------------------
// INPUT
// ------------------------------------------------------------

var _up = false;
var _down = false;
var _confirm = false;

if (MOBILE) {
    
    _confirm = device_mouse_check_button_pressed(0, mb_left);
    
}
else {
    
    _up =
        keyboard_check_pressed(ord("W"))
        || keyboard_check_pressed(vk_up);
    
    _down =
        keyboard_check_pressed(ord("S"))
        || keyboard_check_pressed(vk_down);
    
    _confirm =
        keyboard_check_pressed(vk_enter)
        || keyboard_check_pressed(vk_space);
}

// ------------------------------------------------------------
// NAVEGAÇÃO
// ------------------------------------------------------------

if (_up) {
    menu_opcao--;
    
    if (menu_opcao < 0) {
        menu_opcao = array_length(opcoes) - 1;
    }
}

if (_down) {
    menu_opcao++;
    
    if (menu_opcao >= array_length(opcoes)) {
        menu_opcao = 0;
    }
}

// ------------------------------------------------------------
// MOUSE
// ------------------------------------------------------------

if (!MOBILE) {
    
    var _menu_x = room_width / 2;
    var _menu_y = 360;
    var _espaco = 80;
    
    for (var i = 0; i < array_length(opcoes); i++) {
        
        var _y = _menu_y + (i * _espaco);
        
        if (
            mouse_x > _menu_x - 180
            && mouse_x < _menu_x + 180
            && mouse_y > _y - 35
            && mouse_y < _y + 35
        ) {
            menu_opcao = i;
            
            if (mouse_check_button_pressed(mb_left)) {
                _confirm = true;
            }
        }
    }
}

// ------------------------------------------------------------
// CONFIRMAR
// ------------------------------------------------------------

if (_confirm && !mobile_touch_lock) {
    
    mobile_touch_lock = true;
    
    switch (menu_opcao) {
        
        case 0:
            // JOGAR
            audio_stop_sound(Sd_Menu);
            audio_play_sound(SD_Jogo, 0, true);
            room_goto(Room1);
        break;
        
        case 1:
            // SAIR
            game_end();
        break;
    }
}
// Libera o botão somente depois que ele for solto
if (MOBILE) {
    
    if (!device_mouse_check_button(0, mb_left)) {
        mobile_touch_lock = false;
    }
}
// Pega o texto baseado no estado atual do jogo
var _texto_completo = "";
if (estado_atual == "intro") {
    _texto_completo = dialogos_intro[frase_atual];
} else if (estado_atual == "menu") {
    _texto_completo = opcoes_caminho[caminho_selecionado].desc;
}

// Efeito máquina de escrever: faz as letras surgirem gradualmente
if (char_index < string_length(_texto_completo)) {
    char_index += velocidade_texto;
    texto_exibido = string_copy(_texto_completo, 1, floor(char_index));
}

// Captura as coordenadas do mouse ou touch
var _mx = mouse_x;
var _my = mouse_y;

if (MOBILE) {
    _mx = device_mouse_x(0);
    _my = device_mouse_y(0);
}

// Captura se o jogador clicou ou tocou
var _clicou = false;
if (MOBILE) {
    if (device_mouse_check_button_pressed(0, mb_left)) _clicou = true;
} else {
    if (mouse_check_button_pressed(mb_left)) _clicou = true;
}

// ============================================================================
// LÓGICA DE INTERAÇÃO
// ============================================================================
if (_clicou) {
    
    // 1. Se o texto ainda estiver digitando, faz aparecer tudo imediatamente
    if (char_index < string_length(_texto_completo)) {
        char_index = string_length(_texto_completo);
        texto_exibido = _texto_completo;
    } 
    // 2. Se o texto já terminou de aparecer por completo
    else {
        // --- ESTADO: INTRODUÇÃO ---
        if (estado_atual == "intro") {
            frase_atual++;
            char_index = 0;
            texto_exibido = "";
            
            if (frase_atual >= array_length(dialogos_intro)) {
                estado_atual = "menu";
            }
        } 
        // --- ESTADO: MENU (CLIQUE NO BOTÃO) ---
        else if (estado_atual == "menu") {
            // Posição exata do botão baseada no Draw (1366 - 250 = 1116)
            var _btn_x = 1116;
            var _btn_y = (768 / 2) - 20; // 364
            var _btn_w = 260;
            var _btn_h = 60;
            
            // Calcula as bordas (caixa de colisão) do botão
            var _x1 = _btn_x - (_btn_w / 2);
            var _x2 = _btn_x + (_btn_w / 2);
            var _y1 = _btn_y - (_btn_h / 2);
            var _y2 = _btn_y + (_btn_h / 2);
            
            // Checa se as coordenadas do clique estão dentro da caixa do botão
            if (_mx >= _x1 && _mx <= _x2 && _my >= _y1 && _my <= _y2) {
                room_goto(opcoes_caminho[caminho_selecionado].sala_destino);
            }
        }
    }
}

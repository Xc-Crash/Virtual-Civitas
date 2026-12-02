// 1. Variável de controle do hover (evita erro no clique)
hovered = false;

// 2. Dados da Carta
option_index = -1;
option_text = "";

// 3. Balatro Style - Movimento e Escala
target_x = x;
target_y = y;
current_scale = 1.0;
target_scale = 1.0;

// 4. Balatro Style - Rotação e Ângulo
current_angle = 0;
target_angle = 0;

// 5. Balatro Style - Balanço Automático Contínuo
wobble_timer = random(100);
wobble_speed = 0.05;
wobble_intensity = 2.5;
hover_lift = 0;

// 6. Propriedades da Drop Shadow (Sombra Projetada)
shadow_offset = 0;
current_shadow_offset = 0;

// 7. Dimensões da Carta
card_width = 420;
card_height = 400;
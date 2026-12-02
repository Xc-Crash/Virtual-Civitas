texto = "";
cor = c_aqua;
alfa = 1;

// Configuração da animação elástica e tremor
escala = 0;              // Começa invisível/pequeno para o efeito de "Pop"
vspeed = -5;             // Começa subindo rápido
gravity = 0.3;           // Gravidade puxa para baixo, criando uma curva/salto
hspeed = random_range(-1, 1); // Pequeno desvio aleatório para os lados
tremor = 3;              // Intensidade do tremor inicial
tempo = 0;

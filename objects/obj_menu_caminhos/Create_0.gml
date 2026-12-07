// Estados possíveis: "intro" (diálogo inicial) ou "menu" (confirmar o destino)
estado_atual = "intro";

// Diálogos iniciais do NPC
dialogos_intro = [
    "Saudações, viajante! Vejo que procura testar seus conhecimentos...",
    "À sua direita está o portal que o levará para o teste definitivo.",
    "Entre apenas se estiver preparado!"
];
frase_atual = 0;

// Configuração apontando diretamente para a sua sala chamada Quiz
opcoes_caminho = [
    { nome: "Entrar no Quiz", sala_destino: Quiz, desc: "Avançar para a sala do Quiz e iniciar o desafio." }
];
total_opcoes = 1;
caminho_selecionado = 0;

// Configurações da máquina de escrever
texto_exibido = "";
char_index = 0;
velocidade_texto = 0.5;
image_speed = 4 / 60;
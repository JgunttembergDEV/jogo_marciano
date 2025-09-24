int numeroMarciano; // Número da árvore onde o marciano está escondido
int tentativas = 0;  // Contador de tentativas
int maxTentativas = 10; // Limite de tentativas
String mensagem = "Tente adivinhar em qual árvore o marciano está (1 a 100)"; // Mensagem de instrução
String input = "";   // O que o jogador digita
boolean acertou = false; // Se o jogador acertou ou não

void setup() {
  size(400, 300);
  // Inicializa o número aleatório entre 1 e 100
  numeroMarciano = int(random(1, 101));
  background(34, 139, 34); // Cor de fundo verde (verde floresta)
}

void draw() {
  // Cor de fundo
  background(34, 139, 34); // Fundo verde
  
  // Exibe título e regras com uma fonte maior
  textSize(24);
  fill(0); // Cor preta para o título
  textAlign(CENTER);
  text("Jogo do Marciano", width / 2, 40);

  // Exibe o número de tentativas restantes
  textSize(18);
  fill(0); // Cor preta para as tentativas
  text("Tentativas: " + tentativas + "/" + maxTentativas, width / 2, 80);
  
  // Se o jogador já acertou
  if (acertou) {
    mensagem = "Parabéns! Você encontrou o Marciano em " + tentativas + " tentativas!";
    fill(0, 0, 255); // Cor azul para mensagem de vitória
  } else if (tentativas >= maxTentativas) {
    mensagem = "Você perdeu! O Marciano estava na árvore " + numeroMarciano + ".";
    fill(255, 0, 0); // Cor vermelha para mensagem de derrota
  } else {
    // Dicas de adivinhação
    if (input != "") {
      int palpite = int(input);
      if (palpite < numeroMarciano) {
        mensagem = "O Marciano está em uma árvore maior!";
        fill(0); // Cor preta para dica
      } else if (palpite > numeroMarciano) {
        mensagem = "O Marciano está em uma árvore menor!";
        fill(0); // Cor preta para dica
      }
    }
  }

  // Mensagem de feedback
  textSize(16);
  text(mensagem, width / 2, 120);

  // Exibe o número do palpite do jogador
  textSize(18);
  fill(0); // Cor preta para o palpite
  text("Seu palpite: " + input, width / 2, 160);
  
  // Instruções adicionais
  textSize(14);
  fill(0); // Cor preta para instrução
  text("Digite um número entre 1 e 100 e pressione Enter", width / 2, 220);
  
  // Mostrar mensagem de fim de jogo
  if (acertou || tentativas >= maxTentativas) {
    textSize(18);
    fill(255, 255, 0); // Cor amarela para reiniciar
    text("Pressione 'R' para reiniciar", width / 2, 250);
  }
}

void keyPressed() {
  // Se pressionou Enter, tenta verificar a resposta
  if (key == ENTER) {
    if (input != "") {
      tentativas++;
      int palpite = int(input);
      // Verifica se o jogador acertou
      if (palpite == numeroMarciano) {
        acertou = true;
      }
    }
  }
  
  // Reiniciar o jogo quando o jogador pressionar 'R'
  if (key == 'r' || key == 'R') {
    resetarJogo();
  }
}

void keyTyped() {
  // Permite que o jogador digite um número
  if (key >= '0' && key <= '9') {
    input += key; // Adiciona o dígito digitado ao input
  } else if (key == BACKSPACE && input.length() > 0) {
    input = input.substring(0, input.length() - 1); // Apaga o último dígito
  }
}

// Função para resetar o jogo
void resetarJogo() {
  numeroMarciano = int(random(1, 101));
  tentativas = 0;
  input = "";
  acertou = false;
  mensagem = "Tente adivinhar em qual árvore o marciano está (1 a 100)";
}

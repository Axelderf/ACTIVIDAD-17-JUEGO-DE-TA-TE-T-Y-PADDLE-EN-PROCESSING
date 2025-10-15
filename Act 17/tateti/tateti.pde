int[][] board = new int[3][3];
boolean xTurn = true;
boolean gameEnded = false;
String message = "";
int winType = 0; // 1 = fila (horizontal), 2 = columna (vertical), 3 = diag principal, 4 = diag secundaria
int winIndex = -1;

// 🎵 Opcional: sonido
// import ddf.minim.*; Minim minim; AudioPlayer sonidoWin, sonidoEmpate;

void setup() {
  size(300, 350); // Extra espacio para botón y texto de turno
  resetGame();

  // 🎵 Inicializar sonido (si lo usás)
  // minim = new Minim(this);
  // sonidoWin = minim.loadFile("win.mp3");
  // sonidoEmpate = minim.loadFile("empate.mp3");
}

void draw() {
  background(255);
  drawBoard();
  checkWin();

  // Mostrar turno
  fill(0);
  textSize(16);
  textAlign(CENTER);
  if (!gameEnded) {
    text("Turno: " + (xTurn ? "X" : "O"), width/2, 315);
  }

  // Botón de reinicio
  fill(200);
  rect(100, 320, 100, 25);
  fill(0);
  text("Reiniciar", 150, 337);

  // Mensaje final
  if (gameEnded) {
    fill(0);
    textSize(20);
    textAlign(CENTER, CENTER);
    text(message, width/2, height/2);
  }
}

void drawBoard() {
  stroke(0);
  strokeWeight(2);

  // Líneas del tablero
  for (int i = 1; i < 3; i++) {
    line(i * 100, 0, i * 100, 300);
    line(0, i * 100, 300, i * 100);
  }

  // Dibujar X y O
  for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
      if (board[i][j] == 1) drawX(i, j);
      else if (board[i][j] == 2) drawO(i, j);
    }
  }

  // 🎨 Dibujar línea ganadora (si hay)
  if (gameEnded && winType != 0) drawWinLine();
}

void drawWinLine() {
  stroke(255, 0, 0);
  strokeWeight(4);

  if (winType == 1) { // fila (horizontal) -> winIndex es la fila (0..2)
    float y = winIndex * 100 + 50;
    line(10, y, 290, y);
  } else if (winType == 2) { // columna (vertical) -> winIndex es la columna (0..2)
    float x = winIndex * 100 + 50;
    line(x, 10, x, 290);
  } else if (winType == 3) { // diagonal principal
    line(10, 10, 290, 290);
  } else if (winType == 4) { // diagonal secundaria
    line(10, 290, 290, 10);
  }
}

void drawX(int i, int j) {
  line(i * 100 + 10, j * 100 + 10, (i + 1) * 100 - 10, (j + 1) * 100 - 10);
  line(i * 100 + 10, (j + 1) * 100 - 10, (i + 1) * 100 - 10, j * 100 + 10);
}

void drawO(int i, int j) {
  ellipse(i * 100 + 50, j * 100 + 50, 80, 80);
}

void mousePressed() {
  // Botón de reinicio
  if (mouseX > 100 && mouseX < 200 && mouseY > 320 && mouseY < 345) {
    resetGame();
    return;
  }

  if (gameEnded) return;

  int col = mouseX / 100;
  int row = mouseY / 100;

  // Validar rangos (previene clicks fuera del tablero)
  if (col < 0 || col > 2 || row < 0 || row > 2) return;

  if (board[col][row] == 0) {
    board[col][row] = xTurn ? 1 : 2;
    xTurn = !xTurn;
  }
}

void checkWin() {
  // Comprobar filas (y fijas) -> recorremos row 0..2 y testamos columnas 0..2
  for (int row = 0; row < 3; row++) {
    if (board[0][row] != 0 && board[0][row] == board[1][row] && board[1][row] == board[2][row]) {
      endGame(board[0][row] == 1 ? "Ganó X" : "Ganó O", 1, row); // 1 = fila, winIndex = row
      return;
    }
  }

  // Comprobar columnas (x fijas)
  for (int col = 0; col < 3; col++) {
    if (board[col][0] != 0 && board[col][0] == board[col][1] && board[col][1] == board[col][2]) {
      endGame(board[col][0] == 1 ? "Ganó X" : "Ganó O", 2, col); // 2 = columna, winIndex = col
      return;
    }
  }

  // Diagonal principal (0,0)-(1,1)-(2,2)
  if (board[0][0] != 0 && board[0][0] == board[1][1] && board[1][1] == board[2][2]) {
    endGame(board[0][0] == 1 ? "Ganó X" : "Ganó O", 3, 0);
    return;
  }
  // Diagonal secundaria (2,0)-(1,1)-(0,2)
  if (board[2][0] != 0 && board[2][0] == board[1][1] && board[1][1] == board[0][2]) {
    endGame(board[2][0] == 1 ? "Ganó X" : "Ganó O", 4, 0);
    return;
  }

  // Empate
  boolean full = true;
  for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) if (board[i][j] == 0) full = false;
  if (full && !gameEnded) endGame("Empate", 0, -1);
}

void endGame(String msg, int type, int index) {
  gameEnded = true;
  message = msg;
  winType = type;
  winIndex = index;

  // 🎵 Reproducir sonido (opcional)
  // if (msg.equals("Empate")) sonidoEmpate.play(); else sonidoWin.play();
}

void resetGame() {
  for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) board[i][j] = 0;
  xTurn = true;
  gameEnded = false;
  winType = 0;
  winIndex = -1;
  message = "";
}

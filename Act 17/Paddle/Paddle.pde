PVector ballPos, ballSpeed;
float ballRadius = 15;

float paddleWidth = 20, paddleHeight = 80;
PVector paddle1Pos, paddle2Pos;
float paddleSpeed = 6;

int score1 = 0, score2 = 0;

void setup() {
  size(800, 400, P3D);

  // Posición inicial pelota
  ballPos = new PVector(width/2, height/2, 0);
  ballSpeed = new PVector(4, 3, 0); // solo X e Y

  // Posición inicial paddles
  paddle1Pos = new PVector(30, height/2 - paddleHeight/2, 0);
  paddle2Pos = new PVector(width - 50, height/2 - paddleHeight/2, 0);
}

void draw() {background(255, 255, 255);

  // 🏓 Dibujar pelota
  pushMatrix();
  translate(ballPos.x, ballPos.y, 0);
  fill(255, 255, 255);
  sphere(ballRadius);
  popMatrix();

  // 🏓 Dibujar paddles
  pushMatrix();
  translate(paddle1Pos.x, paddle1Pos.y, 0);
  fill(0, 255, 0);
  box(paddleWidth, paddleHeight, 20);
  popMatrix();

  pushMatrix();
  translate(paddle2Pos.x, paddle2Pos.y, 0);
  fill(255, 0, 0);
  box(paddleWidth, paddleHeight, 20);
  popMatrix();

  // ⚡ Movimiento pelota
  ballPos.add(ballSpeed);

  // 🔄 Rebotes superior e inferior
  if (ballPos.y - ballRadius < 0 || ballPos.y + ballRadius > height) {
    ballSpeed.y *= -1;
  }

  // 🎯 Rebotes contra paddles
  if (ballPos.x - ballRadius < paddle1Pos.x + paddleWidth/2 &&
      ballPos.y > paddle1Pos.y - paddleHeight/2 &&
      ballPos.y < paddle1Pos.y + paddleHeight/2) {
    ballPos.x = paddle1Pos.x + paddleWidth/2 + ballRadius; // evita atravesar
    ballSpeed.x *= -1;
  }

  if (ballPos.x + ballRadius > paddle2Pos.x - paddleWidth/2 &&
      ballPos.y > paddle2Pos.y - paddleHeight/2 &&
      ballPos.y < paddle2Pos.y + paddleHeight/2) {
    ballPos.x = paddle2Pos.x - paddleWidth/2 - ballRadius; // evita atravesar
    ballSpeed.x *= -1;
  }

  // ⚠ Si sale de la pantalla → punto
  if (ballPos.x < 0) { score2++; resetBall(); }
  if (ballPos.x > width) { score1++; resetBall(); }

  // 🎮 Movimiento jugadores
  if (keyPressed) {
    // Jugador 1: W/S
    if (key == 'w' && paddle1Pos.y - paddleHeight/2 > 0) paddle1Pos.y -= paddleSpeed;
    if (key == 's' && paddle1Pos.y + paddleHeight/2 < height) paddle1Pos.y += paddleSpeed;
    // Jugador 2: Flechas
    if (keyCode == UP && paddle2Pos.y - paddleHeight/2 > 0) paddle2Pos.y -= paddleSpeed;
    if (keyCode == DOWN && paddle2Pos.y + paddleHeight/2 < height) paddle2Pos.y += paddleSpeed;
  }

  // 🧾 Marcador simple
  camera(); // HUD 2D
  fill(255);
  textSize(20);
  text("Jugador 1: " + score1, 50, 30);
  text("Jugador 2: " + score2, width - 200, 30);
}

void resetBall() {
  ballPos.set(width/2, height/2, 0);
  // La pelota siempre parte hacia jugador aleatorio
  ballSpeed.set(random(3, 4) * (random(1) > 0.5 ? 1 : -1),
                random(2, 3) * (random(1) > 0.5 ? 1 : -1),
                0);
}

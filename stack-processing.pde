// stack-processing
// Cris Joseph B. Baculio
// December 16, 2026
// a game where you try to stack moving platforms as high as you can using your timing skills
// left click or space bar to place the platforms
// used google antigravity for the initial stacking game and modified the code to include scoring and retry game

ArrayList<float[]> stack = new ArrayList<float[]>(); // [x, y, width]
float x = 0, y = 530, w = 200, speed = 4;
int score = 0;
boolean gameOver = false;

void setup() {
  size(400, 600);
  reset();
}

void reset() {
  stack.clear();
  x = 0;
  y = 530;
  w = 200;
  speed = 4;
  score = 0;
  gameOver = false;
  stack.add(new float[]{100, 560, w}); // Base block
}

void draw() {
  background(30);
  
  // Simple camera scroll when stack reaches upper half
  pushMatrix();
  translate(0, max(0, (height / 2) - y));
  
  // Draw placed blocks
  fill(200);
  for (float[] b : stack) {
    rect(b[0], b[1], b[2], 30);
  }
  
  // Move and draw active block
  if (!gameOver) {
    x += speed;
    if (x < 0 || x + w > width) speed *= -1;
    fill(255);
    rect(x, y, w, 30);
  }
  popMatrix();
  
  fill(255);
  textSize(24);
  text("Score: " + score, 20, 40);
  if (gameOver) text("GAME OVER - Click to Retry", 45, height / 2);
}

void place() {
  if (gameOver) {
    reset();
    return;
  }
  
  float[] top = stack.get(stack.size() - 1);
  float left = max(x, top[0]);
  float right = min(x + w, top[0] + top[2]);
  
  // Missed completely
  if (right <= left) {
    gameOver = true;
    return;
  }
  
  // Trim block to overlap and spawn next
  w = right - left;
  stack.add(new float[]{left, y, w});
  score++;
  y -= 30;
  x = 0;
  speed = abs(speed) + 0.2;
}

void mousePressed() { place(); }
void keyPressed() { if (key == ' ') place(); }

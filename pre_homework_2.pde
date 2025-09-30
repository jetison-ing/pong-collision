Ball ball;
Paddle paddleLeft;
Paddle paddleRight;

int leftCount = 0;
int rightCount = 0;

void setup() {
  size(1000, 700);
  pixelDensity(2);
  ellipseMode(CENTER);
  rectMode(CENTER);
  
  ball = new Ball(width/2, height/2, 8, 0);
  paddleLeft = new Paddle(50, height/2, "wasd");
  paddleRight = new Paddle(width-50, height/2, "arrow");
}

void draw() {
  background(100);
  ball.move();
  ball.display();
  
  paddleLeft.move();
  paddleLeft.display();
  
  paddleRight.move();
  paddleRight.display();
  
  float lefthit = dist(ball.x, ball.y, (paddleLeft.x-20), paddleLeft.y);
  float righthit = dist(ball.x, ball.y, (paddleRight.x+20), paddleRight.y);
  
  if(abs(lefthit) <= 50) {
    ball.hit();
    leftCount++;
  }
  if(abs(righthit) <= 50) {
    ball.hit();
    rightCount++;
  }
  
  textSize(20);
  fill(0);
  textAlign(LEFT);
  text("Hit Count: " + leftCount, 75, 50);
  textAlign(RIGHT);
  text("Hit Count: " + rightCount, width-75, 50);
}

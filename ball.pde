class Ball {
  float x, y;
  float vx, vy;
  float w = 20;
  float h = 20;
  
  Ball(int x, int y, int vx, int vy) {
    this.x = x;
    this.y = y;
    this.vx = vx;
    this.vy = vy;
  }
  
  void display() {
    strokeWeight(5);
    stroke(0);
    fill(255);
    ellipse(x, y, w, h);
  }
  
  void move() {
    x += vx;
    y += vy;
    
    if (x < w/2 || x > width - w/2) {
      vx = -vx;
    }
    
    if (y < h/2 || y > height - h/2) {
      vy = -vy;
    }
  }
  
  void hit() {
    vx = -vx;
    if (y == height/2) {
      vy = random(-1, 1);
    }
    if (y > height/2) {
      vy = random(-4, 0);
    }
    if (y < height/2) {
      vy = random(0, 4);
    }
  }
  
}

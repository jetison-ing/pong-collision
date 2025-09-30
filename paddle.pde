class Paddle {
  float x, y;
  float vy;
  float w = 20;
  float h = 100;
  String mover;
  
  Paddle(int x, int y, String mover) {
    this.x = x;
    this.y = y;
    this.mover = mover;
  }
  
  void display() {
    strokeWeight(5);
    stroke(0);
    fill(255);
    rect(x, y, w, h);    
  }
  
  void move() {
    y = constrain(y, 0+h/2, height-h/2);
    if(mover == "wasd") {
      if(keyPressed) {
        if(key == 'w') {
          y -= 8;
        } else if(key == 's') {
          y += 8;
        }
      }
    } 
    if(mover == "arrow") {
      if(keyPressed) {
        if(key == CODED) {
          if(keyCode == UP) {
            y -= 8;
          } else if(keyCode == DOWN) {
            y += 8;
          }
        }
      }
    }
  }
}

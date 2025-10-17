class Pinguin{
  float x, y, dx, dy, size;
  float moveSpeed = 15;


  Pinguin(float x, float y, float s){
    this.x = x;
    this.y = y;
    size = s;
  }



  void display(){
    pushMatrix();
    translate(x, y);
    scale(size / 120.0);

    // head
    fill(#000000);
    noStroke();
    ellipse(327, 290, 32, 20);

  // arms
  fill(#000000);
  ellipse(301, 290, 15, 55);
  ellipse(353, 290, 15, 55);

  // body
  fill(#000000);
  rect(300, 300, 55, 75, 100);
  fill(#ffffff);
  rect(300, 300, 55, 60, 130);

  // legs
  fill(#e4b25f);
  ellipse(310, 390, 25, 45);
  ellipse(345, 390, 25, 45);


  popMatrix();
  }


  void update() {
    x += dx;
    y += dy;

    if (x < 0) {
      x = 0;
      dx = 0;
    }
    if (x > width - size) {
      x = width - size;
      dx = 0;
    }
    if (y < 0) {
      y = 0;
      dy = 0;
    }
    if (y > height - size) {
      y = height - size;
      dy = 0;
    }
  }

  void setDirection(boolean up, boolean down, boolean left, boolean right) {
    dx = 0;
    dy = 0;
    if (up)    dy = -moveSpeed;
    if (down)  dy = moveSpeed;
    if (right) dx = moveSpeed;
    if (left)  dx = -moveSpeed;
  }



}

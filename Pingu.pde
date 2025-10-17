class Pinguin{
  float x, y, dx, dy, size;
  float moveSpeed = 5;

  Pinguin(float x, float y, float s){
    this.x = x;
    this.y = y;
    size = s;
  }

  void display(){
  pushMatrix();
  translate(x, y);
  scale(size / 120.0);

  // peak (snavel)
  fill(#773940);
  noStroke();
  triangle(-5, -35, 5, -35, 0, -48);

  // head
  fill(#000000);
  ellipse(0, -25, 32, 20);


  // arms
  fill(#000000);
  ellipse(-25, 0, 15, 55);
  ellipse(25, 0, 15, 55);

  // black body
  fill(#000000);
  noStroke();
  rect(-27, -20, 55, 85, 120);

  // white belly
  fill(#ffffff);
  noStroke();
  rect(-27, 30, 55, 30, 120);

  // feet
  fill(#e4b25f);
  strokeWeight(3);
  ellipse(-15, 75, 25, 45);
  ellipse(15, 75, 25, 45);

  popMatrix();
  }

  void update() {
    x += dx;
    y += dy;

  float halfSize = size / 2;
  if (x < halfSize) x = halfSize;
  if (x > width - halfSize) x = width - halfSize;
  if (y < halfSize) y = halfSize;
  if (y > height - halfSize) y = height - halfSize;
  }

  void setDirection(boolean up, boolean down, boolean left, boolean right) {
    dx = 0;
    dy = 0;
    if (up)    dy = -moveSpeed;
    if (down)    dy = moveSpeed;
    if (right) dx = moveSpeed;
    if (left)  dx = -moveSpeed;
  }



}

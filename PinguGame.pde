Pinguin Pingu;


void setup() {
  size(1200, 1000);

  Pingu = new Pinguin(300, 100, 200);



}



void draw(){
  Pingu.display();


}



void keyPressed() {

    // Crewmate movement (WASD)
    if (key == 'w' ) Pingu.dy = -Pingu.moveSpeed;

    if (key == 's' ) Pingu.dy = Pingu.moveSpeed;

    if (key == 'a' ) Pingu.dx = -Pingu.moveSpeed;

    if (key == 'd' ) Pingu.dx = Pingu.moveSpeed;

    // Impostor movement (Arrow keys)
    if (keyCode == UP ) Pingu.dy = -Pingu.moveSpeed;

    if (keyCode == DOWN ) Pingu.dy = Pingu.moveSpeed;

    if (keyCode == RIGHT ) Pingu.dx = Pingu.moveSpeed;

    if (keyCode == LEFT ) Pingu.dx = -Pingu.moveSpeed;



}

void keyReleased() {
  if (key == 'w' || key == 's') Pingu.dy = 0;
  if (key == 'a' || key == 'd') Pingu.dx = 0;

  if (keyCode == UP || keyCode == DOWN) Pingu.dy = 0;
  if (keyCode == LEFT || keyCode == RIGHT) Pingu.dx = 0;
}
// group 7 - Lucas Realino Guaitoli (3710092), Thijmen Lambour (3695212), Piet-Hein Schouten (3708349) , Elena Andreucci (3450341)

import processing.sound.*;

Pinguin pingu;
IceField ice;
Lantern lanterns;

SoundFile winSound;
SoundFile loseSound;
SoundFile nootSound;
SoundFile backgroundMusic;

PImage titleScreen, winScreen, loseScreen;
PFont myFont;

String gameState = "title";
int startTime;
int duration = 20000;

void setup() {
  size(1200, 1000);

  // Load images
  titleScreen = loadImage("./data/pictures/title screen.png");
  winScreen   = loadImage("./data/pictures/pingu victory screen.png");
  loseScreen  = loadImage("./data/pictures/lose_screen.png");

  // Game sounds
  winSound = new SoundFile(this, "./data/sounds/Goed einde.mp3");
  loseSound = new SoundFile(this, "./data/sounds/Slecht einde.mp3");
  nootSound = new SoundFile(this, "./data/sounds/Noot Noot.mp3");
  backgroundMusic = new SoundFile(this, "./data/sounds/Achtergrond muziek.mp3");

  // Load font
  myFont = loadFont("./data/fonts/ComicSansMS-48.vlw");
  textFont(myFont, 30);

  // Initialize objects
  ice = new IceField();
  pingu = new Pinguin(100, 100, 100);
  lanterns = new Lantern(10);
}

void draw() {
  background(0);
  imageMode(CENTER);

  // Title screen
  if (gameState.equals("title")) {
    image(titleScreen, width / 2, height / 2, width, height);
    return;
  }

  // Win or lose screens (drawn first if triggered)
  if (gameState.equals("win")) {
    image(winScreen, width / 2, height / 2, width, height);
    return;
  }
  if (gameState.equals("lose")) {
    image(loseScreen, width / 2, height / 2, width, height);
    return;
  }

  // Gameplay
  ice.draw();
  pingu.update();
  pingu.display();
  lanterns.update();
  lanterns.display();


  // Collision detection
  for (int i = 0; i < lanterns.count; i++) {
    if (!lanterns.active[i]) continue ;
    float d = dist(pingu.x, pingu.y, lanterns.xPos[i], lanterns.yPos[i]);
    if (d < (pingu.size + lanterns.size) / 2) {
      lanterns.active[i] = false;
      nootSound.play();
    }
  }

  // Win condition check
  if (lanterns.allCollected()) {
    gameState = "win";
    pingu.dx = pingu.dy = 0;
    winSound.play();
  }

  // Time-based lose condition
  int elapsed = millis() - startTime;
  if (elapsed >= duration) {
    gameState = "lose";
    pingu.dx = pingu.dy = 0;
    loseSound.play();
  }

  // HUD
  fill(0);
  text("Time: " + max(0, (duration - elapsed) / 1000) + " sec left", 30, 100);
  text("Lanterns left: " + lanterns.remainingCount(), 30, 140);
}

void keyPressed() {
  // Start game
  if (gameState.equals("title") && (key == 's' || key == 'S')) {
    gameState = "playing";
    startTime = millis();
    return;
  }

  // Movement controls
  if (key == 'w' || keyCode == UP)    pingu.dy = -pingu.moveSpeed;
  if (key == 's' || keyCode == DOWN)  pingu.dy =  pingu.moveSpeed;
  if (key == 'a' || keyCode == LEFT)  pingu.dx = -pingu.moveSpeed;
  if (key == 'd' || keyCode == RIGHT) pingu.dx =  pingu.moveSpeed;
}

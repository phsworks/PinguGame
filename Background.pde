class IceField {

  IceField() {
  }

  void draw() {
    noStroke();

    // base color ice
    background(185, 225, 255);

    // canvas with ice glare
    for (int x = 0; x < width; x += 3) {
      for (int y = 0; y < height; y += 3) {

        // variation of glace based on radians
        float glare = 25 * sin(radians(x * 0.8 + y * 0.5));
        float brightness = 220 + glare;

        fill(brightness, 250 + glare, 255);
        rect(x, y, 3, 3);
      }
    }

    noStroke();
    fill(255, 255, 255, 40);
    rect(0, 0, width, height / 3);
  }
}
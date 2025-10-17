class Lantern {
  int count;
  float[] angles, radii, xPos, yPos;
  boolean[] active;
  float swirlSpeed = 0.015;
  float swirlStrength = 0.3;
  float baseRadius = 250;
  float size = 30;
  float r;

  // get all the lanterns and move them with swirl
  Lantern(int count) {
    this.count = count;
    angles = new float[count];
    radii = new float[count];
    xPos = new float[count];
    yPos = new float[count];
    active = new boolean[count];
    for (int i = 0; i < count; i++) {
      angles[i] = random(TWO_PI);
      radii[i] = baseRadius + random(-40, 40);
      active[i] = true;
    }
  }

  void update() {
    float cx = width / 2;
    float cy = height / 2;
    for (int i = 0; i < count; i++) {
      if (!active[i]) continue;
      angles[i] += swirlSpeed + sin(frameCount * 0.02 + i) * 0.001;
      radii[i] += sin(frameCount * 0.03 + i) * swirlStrength;
      xPos[i] = cx + cos(angles[i]) * radii[i];
      yPos[i] = cy + sin(angles[i]) * radii[i];
    }
  }

  void display() {
    noStroke();
    for (int i = 0; i < count; i++) {
      if (!active[i]) continue;
      fill(255, 180, 60, 200);
      ellipse(xPos[i], yPos[i], size, size);
      fill(255, 220, 100, 220);
      ellipse(xPos[i], yPos[i], size * 0.6, size * 0.6);
    }
  }

  // check if all lanterns are collected
  boolean allCollected() {
    for (boolean b : active) {
      if (b) return false;
    }
    return true;
  }

  // show remaining lanterns
  int remainingCount() {
    int c = 0;
    for (boolean b : active) if (b) c++;
    return c;
  }
}
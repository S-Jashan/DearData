void drawAxes () {
  strokeWeight(2);
  stroke(40);
  line (60, 640, 1050, 640);
  line (60, 640, 60, 40);
  fill(60);
  strokeWeight(1);
  textAlign(CENTER);
  textSize(18);
  pushStyle();
  fill(0, 200);
  text ("Games played of solo queue 2v2", (1050-60)/2 + 60, 680);
  pushStyle();
  tint(255, 210);
  image(gc3, 0, 490, 60, 50);
  image(ssl1, 0, 340, 60, 50);
  popStyle();
  pushMatrix();
  translate(20, 560 - (640 - 40)/2);
  rotate(-PI/2);
  text ("Teammate's peak MMR", 0, 0);
  popStyle();
  popMatrix();
}

void drawKey() {
  fill (130, 130, 130, 40);
  stroke(0, 120);
  strokeWeight(2);
  rect (950, 50, 140, 70);
  strokeWeight(1);
  stroke(100, 200, 80);
  fill (0);
  circle(970, 72, 10);
  stroke(200, 100, 80);
  circle(1020, 72, 10);
  fill (0, 200);
  textAlign(CENTER);
  textSize(12);
  text("Win", 990, 75);
  text("Loss", 1040, 75);
  textSize(10);
  text("Average teammate MMR", 1030, 97);
  fill(#FA9092);
  strokeWeight(2);
  stroke(#FA9092);
  line(960, 95, 974, 95);
}

// Called by GameData objects to draw each point
void plotPoints(float a, float b, boolean c, String d) {
  boolean winLoss = false;
  if (d.equals("W")) {
    winLoss = true;
  }
  strokeWeight(2);
  if (winLoss) {
    stroke(100, 200, 80, 180);
  } else {
    stroke(200, 100, 80, 180);
  }
  if (c == false) {
    fill (0);
  }
  circle(a, b, 10);
}

void drawAverage(float a) {
  stroke (#FA9092);
  strokeWeight(2);
  line(60, a, 1050, a);
}

void drawGridY (float a, float b) {
  textSize(12);
  textAlign(LEFT, CENTER);
  stroke(150, 60);
  line(60, a, 1050, a);
  fill(0, 200);
  strokeWeight(2);
  text(int(b), 30, a);
}

void drawGridX (int a, int b) {
  textSize(12);
  fill (0, 200);
  textAlign(CENTER, TOP);
  float xPos = map(a, 0, b, 60, 1050);
  stroke(150, 60);
  line(xPos, 40, xPos, 640);
  text("Game " + a, xPos, 650);
}

void drawTitle (boolean a) {
  int rectTitleY = 75;
  if (a) {
    rectTitleY = 45;
  }
  pushStyle();
  fill(230, 40);
  strokeWeight(4);
  stroke(180, 40, 120, 50);
  rect(265, 45, 570, rectTitleY);
  textSize(30);
  textAlign(CENTER);
  fill(0);
  text ("Dear Data: Rocket League MMR Visualisation", width/2, 75);
  popStyle();
  if (!checkHover) {
    pushStyle();
    textAlign(CENTER);
    textSize(20);
    fill(180, 40, 120, 200);
    text("Start by hovering over a point!", width/2, 110);
    popStyle();
  }
}

// Sets fill colour according to MMR
void fillColour (float a, color b, color c) {
  if (a < 1875) {
    fill(b);
  } else {
    fill (c);
  }
}

Table data;
PImage Mannfield;
PImage vertGradient;
PGraphics pg;
PImage ssl1;
PImage gc3;
PImage gc2;
boolean checkHover = false;
GameData[] games;

void setup () {
  size (1100, 700);
  data = loadTable ("datapts5.csv", "header");
  Mannfield = loadImage("Mannfield.jpg");
  Mannfield.resize(1100, 700);
  vertGradient = loadImage("vertGradient.jpg");
  vertGradient.resize(1100, 700);
  pg = createGraphics(1100, 700);
  pg.beginDraw();
  pg.background(255);
  pg.tint(255, 50);
  pg.image(vertGradient, 0, 0);
  pg.tint(255, 60);
  pg.image(Mannfield, 0, 0);
  pg.endDraw();
  ssl1 = loadImage("ssl1.png");
  gc3 = loadImage("gc3.png");
  gc2 = loadImage("gc2.png");
  int totalData = data.getRowCount();
  games = new GameData[totalData];
  for (int i = 0; i < totalData; i++) {
    games[i] = new GameData(data.getRow(i), i, totalData);
  }
}

void draw () {
  image(pg, 0, 0);
  drawAxes();
  drawKey();
  float sum = 0;
  int totalData = games.length;
  float stepSize = 100;
  for (float v = 1600; v <= 2200; v += stepSize) {
    float yPos = map(v, 1600, 2200, 640, 40);
    drawGridY(yPos, v);
  }
  int gameInterval = 10;
  for (int i = 0; i < totalData; i += gameInterval) {
    drawGridX (i, totalData);
  }
  for (int i = 0; i < totalData; i++) {
    sum += games[i].teamMmr;
    games[i].drawPoint();
  }
  drawTitle(checkHover);
  float averageMmr = sum / totalData;
  float avgY = map(averageMmr, 1600, 2200, 640, 40);
  drawAverage(avgY);
  for (int i = 0; i < totalData; i++) {
    games[i].drawInterface();
  }
}

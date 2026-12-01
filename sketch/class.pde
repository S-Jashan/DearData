// GameData class encodes each game with its attributes
class GameData {
  String name;
  float teamMmr;
  int points;
  String winResult;
  String tag;
  int daysInSeason;
  float mapMmr;
  float mapGames;
  color gcHover = color(#F57E60);
  color sslHover = color(#F560AB);
  color gcRect = color(200, 20, 40, 130);
  color gcStroke = color(0);
  color gcText = color(247, 220, 216);
  color sslRect = color(230, 30, 80, 130);
  color sslStroke = color(0);
  color sslText = color(227, 200, 224);
  color sslName = color(#ED88D1);
  color gcName = color(#EDC788);

  GameData(TableRow row, int index, int totalRows) {
    name = row.getString(0);
    teamMmr = row.getInt(1);
    points = row.getInt(2);
    winResult = row.getString(3);
    tag = row.getString(4);
    daysInSeason = row.getInt(5);

    mapMmr = map(teamMmr, 1600, 2200, 640, 40);
    mapGames = map(index, 0, totalRows - 1, 90, 1030);
  }

  boolean isHovered() {
    return dist(mouseX, mouseY, mapGames, mapMmr) <= 5;
  }

  int hoverStart = 0;
  boolean wasHovered = false;

  // Draws the individual game's data point
  void drawPoint() {
    boolean isInside = false;
    if (isHovered()) {
      fillColour(teamMmr, gcHover, sslHover);
      isInside = true;
      if (!wasHovered) {
        hoverStart = millis();
        wasHovered = true;
      }
      if (millis() - hoverStart >= 1000) {
        checkHover = true;
      }
    } else {
      wasHovered = false;
    }
    plotPoints(mapGames, mapMmr, isInside, winResult);
  }

  // Displays additional game information when hovered
  void drawInterface() {
    if (isHovered()) {
      int rectY = mouseY + 17;
      if (rectY >= 560) {
        rectY = 420;
      }
      int rectX = mouseX - 125;
      if (rectX < 5) {
        rectX = 5;
      }
      if (rectX > width - 255) {
        rectX = width - 255;
      }
      if (teamMmr >= 1875) {
        pushStyle();
        tint(200, 120, 160);
        image(ssl1, rectX + 15, rectY - 17.5, 220, 170);
        popStyle();
      } else if (teamMmr >= 1715) {
        pushStyle();
        tint(150, 120, 110);
        image(gc3, rectX + 15, rectY - 17.5, 220, 170);
        popStyle();
      } else {
        pushStyle();
        tint(150, 120, 110);
        image(gc2, rectX + 15, rectY - 17.5, 220, 170);
        popStyle();
      }
      if (teamMmr < 1875) {
        fill(gcRect);
        strokeWeight(3);
        stroke(gcStroke);
      } else {
        fill (sslRect);
        strokeWeight(3);
        stroke(sslStroke);
      }
      rect(rectX, rectY, 250, 135);
      fillColour(teamMmr, gcName, sslName);
      textSize(18);
      textAlign(CENTER);
      text(name, rectX + 125, rectY + 20);
      fillColour(teamMmr, gcText, sslText);
      textSize(14);
      text("S23 Peak: " + int(teamMmr), rectX + 125, rectY + 40);
      if (winResult.equals("W")) {
        fill(#B1F7B4);
        text("Win", rectX + 125, rectY + 60);
      } else {
        fill(#FA7272);
        text("Loss", rectX + 125, rectY + 60);
      }
      fillColour(teamMmr, gcText, sslText);
      if (points > 0) {
        fill(#A3F5D7);
      } else {
        fill(#DBF56D);
      }
      text("Points: " + points, rectX + 125, rectY + 80);
      fillColour(teamMmr, gcText, sslText);
      if (!tag.equals("n/a")) {
        fill(#6DABF5);
        textSize(18);
        text(tag, rectX + 125, rectY + 100);
        textSize(14);
      } else {
        text("No tag", rectX + 125, rectY + 100);
      }
      fillColour(teamMmr, gcText, sslText);
      text("Days into the ranked season: " + daysInSeason, rectX + 125, rectY + 120);
    }
  }
}

/*
Image Credits:

Green Tea:
Herbal tea icons created by Konkapp - Flaticon
https://www.flaticon.com/free-icons/herbal-tea

Matcha:
Matcha icons created by everyday icon - Flaticon
https://www.flaticon.com/free-icons/matcha

Water:
Bottle icons created by Magnific - Flaticon
https://www.flaticon.com/free-icons/bottle
*/
Table data;

Sd[] drinks;

PImage gT;
PImage m;
PImage w;
int startTime;

//change some things here
void setup() {
  size(600, 700);
  gT = loadImage("herbal-tea.png");
  m = loadImage("drink.png");
  w = loadImage("water.png");
  
  imageMode(CENTER);

  data = loadTable("drinks_data.csv", "header");

  drinks = new Sd[data.getRowCount()];
  
  for (int i = 0; i < data.getRowCount(); i++) {
    int z= data.getInt(i, "duration_minutes");
    int t = data.getInt(i, "drink_type");
    
    drinks[i] = new Sd(z, t);
  }

  println(data.getRowCount());
  startTime = millis();
}
//to here
void draw() {
  drawBG();

  fill(228, 219, 241);
  textSize(25);
  text("Sips & Studies", 200, 35);
  
  fill(228, 219, 241);
  textSize(10);
  text("- A visual diary of my focus habits",450, 45 );
  
 
 
  for (int i = 0; i < drinks.length ; i++) {
    int col = i % 10;
    int row = i / 10;
   
    float x = 35 + col * 58;
    float y = 75 + row * 50;
   
    float progress
    = constrain(
    (millis() - startTime - i * 35) / 250.0, 0, 1
);

    if (progress > 0) {
      drinks[i].display(x, y, progress);

}
   
  }
  
  drawLg();
  
  // checking whether the mouse is hovering over a drink
  for (int i = 0; i < drinks.length; i++) {

    int col = i % 10;
    int row = i / 10;

    float x = 35 + col * 58;
    float y = 75 + row * 50;

    if (millis() - startTime >= i * 35 + 250
    && drinks[i].isHovered(x, y)) {
      drinks[i].showiNfo(i + 1, x, y);
      break;
    }
  }

}
class Sd {
  int duration;
  int type;
  
  Sd(int z, int t){
    duration = z;
    type = t;
  }
  
  String getName() {
    if (type == 1){
      return "Green Tea";
    }
     else if (type == 2){
       return "Matcha";}
     else {
       return "water";
     }
  }
  
  boolean isHovered(float x, float y) {
  return dist(mouseX, mouseY, x, y) < 22;
}
    // Display method
  void display(float x, float y, float progress) {
    float imageSize = map(duration, 10, 60, 18, 36);
    
    float pop = sin(progress * HALF_PI);
    imageSize = imageSize * pop; 
    
    
    if (type == 1) {
    image(gT, x, y, imageSize, imageSize);
  }
  else if (type == 2) {
    image(m, x, y, imageSize, imageSize);
  }
  else {
    image(w, x, y, imageSize, imageSize);
    
    }
  }
  void showiNfo(int number, float x, float y){
    float boxX = constrain(x + 15, 0, width - 180);
    float boxY = constrain(y + 15, 0, height - 75);
    
    // box
    rectMode(CORNER);
    fill(255);
    noStroke();
    rect(boxX, boxY, 180, 75, 8);
    
    fill(30);
    textAlign(LEFT);
    textSize(12);
    
    text("OBSERVATION #" + number, boxX + 10, boxY + 18);
    text("DRINK: " + getName(), boxX + 10, boxY + 38);
    text("MINS FOCUSED: " + duration + " mins", boxX + 10, boxY + 58);
    textAlign(LEFT, BASELINE);
  }
  
}

void drawBG() {
  background(41, 36, 56);
  stroke(54, 124, 155, 50);
  strokeWeight(2);
  
  //vertical line
  for (int x = 0; x < width; x+= 26){
    line(x, 0, x, height);
  }
  //horrizontal line
  for (int y = 0; y < height; y += 26){
    line(0, y, width, y);
  }
}

void drawLg() {
  //lg bg
  rectMode(CORNER);
  noStroke();
  fill(230, 207, 252, 200);
  rect(20, 565, 560, 115, 12);
  
  //heading
  fill(36, 76, 104);
  textAlign(LEFT, BASELINE); 
  textSize(15);
  text("VISULAIZATION KEY", 35, 585); 
  
  //GT
  image(gT, 70, 610, 28, 28);
  textSize(17);
  text("Green Tea", 110, 615);
  
  //matcha
  image(m, 265, 610, 28, 28);
  text("Matcha", 295, 615);
  
  //water
  image(w, 440, 610, 28, 28);
  text("Water", 480, 615);
  
  stroke(54, 124,155, 70);
  strokeWeight(1);
  
    //explaning the image size
  textSize(15);
  text("Smaller image = shorter focus time", 30,645);
  
  text("Larger image = longer focus time",350, 645);

  //interaction instructions
  textSize(10);
  text("Hover over any drink to explore its data.", 200, 673);


}

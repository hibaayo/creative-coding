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

//change some things here
void setup() {
  size(600, 600);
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
}
//to here
void draw() {
  background(30);
 
  fill(255);
  textSize(20);
  text("Dear Data: 100 Study Drinks", 50, 35);
 
  // drawing 100 circles in a 10x10 grid
  for (int i = 0; i < drinks.length ; i++) {
    int col = i % 10;
    int row = i / 10;
   
    float x = 35 + col * 58;
    float y = 75 + row * 50;
   
    drinks[i].display(x, y);
   
    // draw number underneath
    fill(200);
    textSize(10);
    text("#" + (i + 1), x - 8, y + 23);
  }
}

//  method that returns a value
float getCircleSize(int minutes) {
  return minutes * 1.1;
}

class Sd {
  int duration;
  int type;
  
  Sd(int z, int t){
    duration = z;
    type = t;
  }
    // Display method
  void display(float x, float y) {
    float imageSize = getCircleSize(duration) * 0.5;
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
}

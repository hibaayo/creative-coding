Table data;

Sd[] drinks;

//change some things here
void setup() {
  size(600, 600);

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
 
  // drawing 100 circles in a 5x5 grid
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

    if (type == 1) fill(220, 130, 70); // Green Tea = Orange
    else if (type == 2) fill(110, 190, 130); // Match = Green
    else fill(90, 170, 230);  // Water = Blue

    float circleSize = getCircleSize(duration) * 0.5;

    noStroke();
    circle(x, y, circleSize);
  }
}

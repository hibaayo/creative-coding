Table data;

int[] durations;
int[] types;

//change some things here
void setup() {
  size(600, 600);

  data = loadTable("drinks_data .csv", "header");

  durations = new int[data.getRowCount()];
  types = new int[data.getRowCount()];

  for (int i = 0; i < data.getRowCount(); i++) {
    durations[i] = data.getInt(i, "duration_minutes");
    types[i] = data.getInt(i, "drink_type");
  }

  println(data.getRowCount());
}
//to here
void draw() {
  background(30);
 
  fill(255);
  textSize(20);
  text("Dear Data: 100 Study Drinks", 50, 35);
 
  // drawing 25 circles in a 5x5 grid
  for (int i = 0; i < durations.length ; i++) {
    int col = i % 10;
    int row = i / 10;
   
    float x = 35 + col * 58;
    float y = 75 + row * 50;
   
    // picking color by drink type
    if (types[i] == 1) fill(220, 130, 70);      // Green Tea = Orange
    else if (types[i] == 2) fill(110, 190, 130); // Match = Green
    else fill(90, 170, 230);                     // Water = Blue
   
    // Call our method that returns a value for the circle size
    float circleSize = getCircleSize(durations[i])* 0.5;
   
    noStroke();
    circle(x, y, circleSize);
   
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

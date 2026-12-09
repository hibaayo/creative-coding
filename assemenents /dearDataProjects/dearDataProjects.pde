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
String[] data;

Sd[] drinks;

PImage gT;
PImage m;
PImage w;
int starttime;

int[] dkcount = new int[3];
int[] total_z = new int[3];
float[] average_z = new float[3];
boolean battlemode = false;
boolean focusbattle = false;
int startbattle;

//change some things here
void setup() {
  size(600, 700);
  gT = loadImage("herbal-tea.png");
  m = loadImage("drink.png");
  w = loadImage("water.png");
  
  imageMode(CENTER);
//here
  data = loadStrings("drinks_data.csv");

  drinks = new Sd[data.length-1];
  
  for (int i = 1; i < data.length; i++) {
    
    String[] datait = split(data[i], ",");
    int z= int(datait[1]);
    int t = int(datait[2]);
    
    int colum = (i -1) %10;
    int row = (i-1)/ 10;
    float x = 35 + colum *58;
    float y = 75 + row * 50;
    drinks[i -1] = new Sd(z,t,x,y);
  }
  println(drinks.length);


  //to here
  calc();
  println("Drink count:");
  println("Green Tea: " + dkcount[0]);
  println("Matcha: " + dkcount[1]);
  println("Water: " +dkcount[2]);
  println("average");
  println("Green Tea: " +average_z[0]);
  println("Matcha: " +average_z[1]);
  println("Water: " +average_z[2]);
  starttime = millis();
}
//to here
void draw() {
  drawBG();
  if (battlemode == true){
    battle();
  }
  else{    
  fill(228, 219, 241);
  textSize(25);
  text("Sips & Studies", 200, 35);
  
  fill(228, 219, 241);
  textSize(10);
  text("- A visual diary of my focus habits",450, 45 ); 
  }
  for (int i = 0; i < drinks.length ; i++) {
    drinks[i].move();
    float x = drinks[i].x;
    float y = drinks[i].y;
   
    float progress
    = constrain(
    (millis() - starttime - i * 35) / 250.0, 0, 1
);

    if (battlemode == true){
      if(millis()- startbattle > 2000 && millis() -startbattle < 4000){
        drinks[i].shake();
      }
      else{
        drinks[i].display(x,y,1);
      }
    }

   else if(progress >0){
      drinks[i].display(x,y,progress);
    }

}
   
  if (battlemode == false) {
    drawLg(); 
  }
  else{
    finalscores();
    finalwinner();
    battle_button();
  }
  button();
  imagecredidts();
  
  //checking whether the mouse is hovering over a drink
  if (battlemode == false) {
    for (int i = 0; i < drinks.length; i++) {
      float x = drinks[i].x;
      float y = drinks[i].y;

      if (millis() - starttime >= i * 35 + 250
      && drinks[i].hovering(x, y)) {
        drinks[i].showiNfo(i + 1, x, y);
        break;
      }
    }
  }
}
     
class Sd {
  int duration;
  int type;
  float x ,y;
  float dx,dy;
  float targetX, targetY;
  
  Sd(int z, int t, float h,float k){
    duration = z;
    type = t;
    
    x= h;
    y = k;
    dx = 3;
    dy = 3;
    targetX = x;
    targetY = y;
  }
  
  void move(){
    if (x < targetX){
      x = x +dx;
      if (x>targetX){
        x = targetX;}
    }
    else if(x > targetX){
      x = x-dx;
      if(x < targetX){
        x = targetX;
      }
    }
    if (y < targetY){
      y =y +dy;
      if (y  > targetY){
        y = targetY;}
    }
    else if(y > targetY){
      y = y-dy;
      if (y<targetY){
        y = targetY;}
    }
  }
  void shake() {
    float shakeX = random(-2,2);
    float shakeY = random(-2,2);
    display(x+ shakeX,y +shakeY, 1);
  }
  
  
  String name() {
    if (type == 1){
      return "Green Tea";
    }
     else if (type == 2){
       return "Matcha";}
     else {
       return "water";
     }
  }
  
  boolean hovering(float x, float y) {
  return dist(mouseX, mouseY, x, y) < 22;
}
    //display method 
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
    text("DRINK: " + name(), boxX + 10, boxY + 38);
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
void calc() {
  for (int i = 0; i< drinks.length; i++) {
    int index = drinks[i].type - 1;
    dkcount[index]++;
    total_z[index] += drinks[i].duration;}
  for (int i = 0; i < 3; i++) {
    if (dkcount[i] >0){
      average_z[i] = (float) total_z[i]  /dkcount[i];
    }
  }
}
void button(){
  rectMode(CORNER);
  stroke(0);
  
  fill(73, 64, 93);
  rect(30, 10, 145, 30, 8);
  
  fill(255);
  textSize(12);
  textAlign(CENTER, CENTER);
  if (battlemode == true){
    text("BACK TO GRID", 100, 25);
  }
  else{
    text("BATTLE MODE", 100,25);
  }
  
  textAlign(LEFT,BASELINE);}
  
void mousePressed() {
  if (mouseX >= 30 && mouseX <= 175
    && mouseY >= 10 && mouseY <= 40) {
      battlemode = !battlemode;  //reversering the inital boolean i created so that when the button is clicked it is the true
      startbattle = millis();
      
      if (battlemode == true){
        team(); // go teams
      }
      else {
        grid_position(); } // go back to og
      
      println(battlemode);
    }
    if (battlemode == true){
      if(mouseX >= 25 && mouseX <= 290 && mouseY >= 625 && mouseY <= 670){
        focusbattle = false;   // popularity buuton
        startbattle = millis();
      }
      if( mouseX >= 310 && mouseX <= 575 && mouseY >=625 && mouseY<=670){
        focusbattle = true;
        startbattle =millis();
      }
    }
}
  
    
void team(){
  int[] team_num = new int[3];
  for (int i =0; i<drinks.length; i++){
    int index = drinks[i].type -1;
    int colum = team_num[index] % 5;
    int row = team_num[index] / 5;
    drinks[i].targetX =37 + index* 195 + colum*34;
    drinks[i].targetY = 185 +row *32;
    team_num[index]++;}
}

void grid_position(){
  for (int i = 0; i<drinks.length; i++){
    int colum = i% 10;
    int row = i/10;
    drinks[i].targetX = 35 + colum*58;
    drinks[i].targetY = 75 + row *50;
  }
}//allows to go back to og positions 


void battle(){
  rectMode(CORNER);
  textAlign(CENTER, CENTER) ;

  fill(228, 219, 241);
  textSize(28);
  text("BATTLE OF THE DRINKS", 300, 80);
  textSize(12);
  text("Which drink dominates my study sessions?", 300, 110);
  //green tea
  fill(64, 54,79);
  stroke(233, 163, 78);
  rect(15, 135,180,380,12);
  //matcha team
  stroke(145, 199, 139);
  rect(210, 135, 180, 380, 12);
  //water team
  stroke(120, 183, 232);
  rect(405, 135, 180, 380, 12);
  //names
  textSize(17);
  fill(233, 163, 78);
  text("GREEN TEA", 105,155);
  fill(145, 199, 139);
  text("MATCHA",300, 155);
  fill(120, 183, 232) ;
  text("WATER", 495, 155);

  textAlign(LEFT,BASELINE);
}

void battle_button(){
  rectMode(CORNER);
  noStroke();
  if (focusbattle == false){
    fill(121, 107, 152);
  }
  else{
    fill(73,64,93);
  }
  rect(25,625,265,45,8);
  
  if(focusbattle == true){
    fill(121,107,152);
  }
  else{
    fill(73,64,93);
  }
  rect(310,625,265,45,8);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(15);
  
  text("POPULARITY BATTLE", 157,647);
  text("FOCUS BATTLE",442,647);
  textAlign(LEFT, BASELINE);
}

float thescore(int index){
  if(focusbattle == true){
    return average_z[index];
  }
  else{
    return dkcount[index];
  }
}
void finalscores(){
  float progress = constrain((millis()-startbattle - 6000)/ 2000.0,0,1);
  for(int i = 0 ; i<3; i++){
    float score = thescore(i);
    float barwidth ;
    if (focusbattle==true){
       barwidth = map(score, 0, 60,0, 150);
    }
    else{
      barwidth = map(score, 0,drinks.length, 0, 150);
    }
    float x = 30 + i *195;
    rectMode(CORNER);
    noStroke();
    //em score
    fill(41, 36, 56);
    rect(x, 465, 150, 12, 5);


    if (i == 0) {
      fill(233, 163, 78);//greentea color
    }
    else if (i == 1) {
      fill(145, 199, 139); //matcha 
    }
    else {
      fill(120, 183, 232);//water
    }
    //making the score bar
    rect(x, 465, barwidth * progress, 12, 5);

    fill(228, 219, 241);
    textAlign(CENTER, CENTER);
    textSize(14);

    if (focusbattle == true) {
      text(nf(score * progress, 0, 2)+ " mins",
        x + 75, 495);
    }
    else{
      text(int(score * progress) + " drinks" ,
        x + 75, 495);
    }
  }

  textAlign(LEFT, BASELINE);
}

int win() {
  int winner = 0;
  for(int i = 1; i<3; i ++){
    if(thescore(i)>thescore(winner)) {
      winner = i;
    }
  }
  return winner;
}

void finalwinner() {

  if (millis() - startbattle >= 8000) {

    int winner = win();
    String winnername = "";
    if (winner == 0) { //this to show the winning drink
      winnername = "GREEN TEA";
      image(gT,300, 550, 65, 65);
    }
    else if (winner == 1) {
      winnername = "MATCHA";
      image(m, 300, 550, 65, 65);
    }
    else {
      winnername ="WATER";
      image(w, 300, 550, 65, 65);
    }
    noStroke();
    fill(255, 215, 0);
    beginShape();//crown
    vertex(280, 515);
    vertex(275, 495);
    vertex(290,505);
    vertex(300, 488);
    vertex(310, 505);
    vertex(325, 495);
    vertex(320, 515);
    endShape(CLOSE);

    fill(228, 219, 241);
    textAlign(CENTER, CENTER);
    textSize(23);

    text(winnername + " WINS!", 300, 590); //announcement

    textSize(11);

    if (focusbattle == true) {
      text("Longest average focus time", 300, 610);
    }
    else {
      text("The frequently chosen drink", 300, 610);
    }

    textAlign(LEFT, BASELINE);
  }
}
void imagecredidts() {
  fill(228, 219, 241);
  textSize(10);
  textAlign(CENTER,CENTER);
  text("icons by konkapp, everyday icon and magnific - Flaticon.com",300, 690);
  textAlign(LEFT, BASELINE);
}

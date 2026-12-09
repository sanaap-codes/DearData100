//DATA
String[] lines; //Array of Strings to store file lines
String[] days = {"monday", "tuesday", "wednesday", "thursday", "friday", "saturday", "sunday"};
String[] dayLabels = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"};
String[] drinkNames = {"water", "milk", "rubiconMango", "icedCoffee", "tea", "matcha", "soda", "juice"};
float[] drinkAmounts = {0.5, 1, 1.5, 2};

//FONTS
PFont labelFont;
PFont keyFont;

//LAYOUT
float blockWidth = 130;
float margin = 15; //Gap from sketch sides
float blockTop = 40; //How far down block starts

void setup() {
  size(1100, 700);
  noLoop();
  
  lines = loadStrings("data.txt");
  labelFont = loadFont("BerlinSansFB-Reg-17.vlw");
  keyFont = createFont("Arial", 16);
}

void draw() {
  background(#152238);
  drawBlocks();
  drawFishes();
  drawColourKey();
  drawSizeKey();
  drawInformationBox();
}

//FUNCTION TO DRAW BLOCKS & ADD LABELS
void drawBlocks() {
  //For loop to draw blocks for each day
  for (int i=0;i<7;i+=1) {
    float leftEdge = margin + i * blockWidth + 4;
    
    //Draw block
    fill(#23395d);
    noStroke();
    rect(leftEdge, blockTop, blockWidth-8, 540, 8);
    
    //Draw labels above each
    fill(255);
    textFont(labelFont);
    textAlign(CENTER);
    text(dayLabels[i], leftEdge+60, blockTop-10);
  }
}

//FUNCTION TO DRAW FISH
void drawFishes() {
  //Counter to track how many fish placed in each day, so next fish knows where to be placed
  int[] counts = new int[7];
  
  //For loop which skips header, splits each line at commas, and assigns values
  for (int row=1; row<lines.length; row+=1) {
    String[] parts = split(lines[row], ',');
    
    String day = parts[0];
    String drink = parts[1];
    float amount = float(parts[2]);
    
    //Turn the day name into a number, e.g. monday = 0
    int d = -1;
    for (int i=0; i<days.length; i+=1) {
      if (days[i].equals(day)) {
        d = i;
      }
    }
    
    //Works out how far across the fish goes, moves the fish column based on the day
    float x = margin + d * blockWidth + 70;
    //Works out how far down the fish goes
    float y = 65 + counts[d] * 32;
    //Increments day counter so same day fish go down
    counts[d] += 1;
    
    //Create fish object and draw
    Fish f = new Fish(drink, x, y, amount);
    f.display();
  }
}

//FUNCTION TO DRAW COLOUR KEY
void drawColourKey() {
  //Key heading
  fill(#99C0FC);
  textFont(keyFont);
  textAlign(LEFT);
  text("Colour = drink", margin, 610);
  
  //For loop, goes through each drink name, and displays fish colour with name
  for (int i=0; i<drinkNames.length; i+=1) {
    float keyX = 75 + i * 115;
    Fish keyFish = new Fish(drinkNames[i], keyX, 640, 1);
    keyFish.display();
    
    fill(255);
    textAlign(CENTER);
    textFont(keyFont);
    text(drinkNames[i], keyX, 670);
  }
}

//FUNCTION TO DRAW SIZE KEY
void drawSizeKey() {
  //Key heading
  fill(#99C0FC);
  textFont(keyFont);
  textAlign(RIGHT);
  text("Size = amount", width-margin, blockTop+10);
  
  //For loop, goes through each drink amount, and displays fish size with name
  for (int i=0; i<drinkAmounts.length; i+=1) {
    float keyY = 75 + i * 65;
    Fish keyFish = new Fish("water", width-margin-35, keyY, drinkAmounts[i]);
    keyFish.display();
    
    fill(255);
    textAlign(CENTER);
    textFont(keyFont);
    text(str(drinkAmounts[i]), width-margin-40, keyY+30);
  }
}

//FUNCTION TO DRAW INFORMATION BOX
void drawInformationBox() {
  //Draw box
  fill(#23395d);
  noStroke();
  rect(width-160, height-350, 150, 160, 8);
  
  //Add text
  fill(#99C0FC);
  textAlign(TOP, LEFT);
  textFont(keyFont);
  text("Drink info", width-120, height-320);
  fill(255);
  text("Day: ", width-145, height-290);
  text("Drink: ", width-145, height-260);
  text("Amount: ", width-145, height-230);
}

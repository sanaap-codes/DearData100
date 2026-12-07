//Array of Strings to store file lines
String[] lines;
String[] days = {"monday", "tuesday", "wednesday", "thursday", "friday", "saturday", "sunday"};
String[] dayLabels = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"};

float blockWidth = 130;
//Gap from sketch sides
float margin = 15;

float blockTop = 40; //How far down block starts

void setup() {
  size(950, 700);
  noLoop(); //Picture doesnt change
  lines = loadStrings("data.txt");
}

void draw() {
  background(#152238);
  drawBlocks();
  drawFishes();
}

void drawBlocks() {
  for (int i=0;i<7;i+=1) {
    float leftEdge = margin + i * blockWidth + 4;
    fill(#23395d);
    noStroke();
    rect(leftEdge, blockTop, blockWidth-8, 540, 8);
    //Draw labels
    fill(255);
    textAlign(CENTER);
    textSize(16);
    text(dayLabels[i], leftEdge+60, blockTop-10);
  }
}

void drawFishes() {
  //Counter to track how many fish placed in each day
  int[] counts = new int[7];
  
  //For loop which skips header, splits each line at commas, and assigns values
  for (int row=1; row<lines.length; row+=1) {
    String[] parts = split(lines[row], ',');
    
    String day = parts[0];
    String drink = parts[1];
    float amount = float(parts[2]);
    
    //Find and assign a day number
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

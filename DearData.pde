//Array of Strings to store file lines
String[] lines;
String[] days = {"monday", "tuesday", "wednesday", "thursday", "friday", "saturday", "sunday"};

void setup() {
  size(1200, 700);
  noLoop(); //Picture doesnt change
  lines = loadStrings("data.txt");
}

void draw() {
  background(#2BD1ED);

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
    
    //Create fish object and draw
    Fish f = new Fish(drink, 30+ row*11, 150, amount);
    f.display();
  }
}

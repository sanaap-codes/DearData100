//Class/blueprint for each fish

class Fish {
  //Variables to control the position, size (FishLengthgth) and colour
  float x; //Position
  float y;
  float amount;
  float fishLength;
  String drink;
  color fishColour;
  
  //CONSTRUCTOR
  Fish(String startDrink, float startX, float startY, float startAmount) {
    drink = startDrink;
    x = startX;
    y = startY;
    amount = startAmount;
    fishLength = 14 + amount*24; //Using the amount to set the length
    
    //Set colour of fish based on drink
    fishColour = color(0);
    if (drink.equals("water")) {
      fishColour = color(8, 216, 255);
    } else if (drink.equals("milk")) {
      fishColour = color(252, 252, 250);
    } else if (drink.equals("icedCoffee")) {
      fishColour = color(110, 63, 70);
    } else if (drink.equals("matcha")) {
      fishColour = color(21, 232, 109);
    } else if (drink.equals("tea")) {
      fishColour = color(232, 140, 60);
    } else if (drink.equals("rubiconMango")) {
      fishColour = color(237, 198, 21);
    } else if (drink.equals("juice")) {
      fishColour = color(245, 5, 149);
    } else if (drink.equals("soda")) {
      fishColour = color(177, 5, 245);
    } 
  }
  
  //METHOD TO DRAW THE FISH
  void display() {
    stroke(255);
    strokeWeight(0.8);
    fill(fishColour);
    
    //Body FishLength wide and half as tall. with other elements based on FishLength fraction
    //so they always stay in the correct position regardless of size
    
    //Fish tails
    triangle(x-fishLength/2, y, x-fishLength*0.8, y-fishLength/4, x-fishLength*0.8, y+fishLength/4);

    //Fish body
    ellipse(x, y, fishLength, fishLength/2);

    //Fish eye
    fill(0);
    noStroke();
    ellipse(x+fishLength/4, y-fishLength/10, 4, 4);
  }
}

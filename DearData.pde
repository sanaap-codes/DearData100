Fish fish1;
Fish fish2;

void setup() {
  size(600, 300);
  fish1 = new Fish("milk", 100, 100, 0.5);
  fish2 = new Fish("matcha", 400, 200, 1.75);
}

void draw() {
  background(#2BD1ED);
  fish1.display();
  fish2.display();
}

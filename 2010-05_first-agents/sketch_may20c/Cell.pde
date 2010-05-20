// A Cell object

class Cell {

  // A cell object knows about its location in the grid as well as its size with the variables x, y, w, h.
  float x,y;   // x,y location
  float w,h;   // width and height
  float c; // angle for oscillating brightness
  float block; // whether it contains a building block or not  
  
  // Cell Constructor
  Cell(float tempX, float tempY, float tempW, float tempH, float tempColor) {
    x = tempX;
    y = tempY;
    w = tempW;
    h = tempH;
    c = tempColor;
  }
  
  // Whether it has a building block or not
    
 
  
  // Oscillation means increase angle

  
  void display() {
    stroke(150);
    // Color calculated using sine wave
    fill(c);
    rect(x,y,w,h);
  }
  
  void drive() {
  x = x + xspeed;
    if (x > width) {
      x = 0;
    }
  }
}

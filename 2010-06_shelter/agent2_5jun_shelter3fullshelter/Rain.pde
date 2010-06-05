//
//
//int numSpots = 20;
//// Declare and create the array
//Spot[] spots = new Spot[numSpots];
//
//
//  for (int i = 0; i < spots.length; i++) {
//    float x = 10 + i * 8;
//    float rate = 0.5 + i * 0.05;
//// Create each object
//    spots[i] = new Spot(x, 50, 5, rate);
//  }
//  
//  
//    for (int i = 0; i < spots.length; i++) {
//    spots[i].move(); // Move each object
//    spots[i].display(); // Display each object
//    }
//    
//    
//
//class Spot {
//  int x, y; // X-coordinate, y-coordinate
//  float diameter; // Diameter of the circle
//  float speed; // Distance moved each frame
//  int direction = 1; // Direction of motion (1 is down, -1 is up)
//  int i,j;
//
//  // Constructor
//  Spot(float xpos, float ypos, float dia, float sp) {
//    x = int(xpos);
//    y = int(ypos);
//    diameter = dia;
//    speed = sp;
//  }
//
//  void move() {
//    y += (speed * direction);
//    if ((y > (height - diameter / 2)) || (y < diameter / 2)) {
//      direction *= -1;
//    }
//  }
//
//  void display() {
//    i=(x-gridSize/2)/gridSize;
//    j=(y-gridSize/2)/gridSize;
//    if(cgrid[i][j].shelter != true) {
//    ellipse(x, y, diameter, diameter);
//    }
//  }
//}
//


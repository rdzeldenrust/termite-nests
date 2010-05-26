Agent ac1, ac2; // Declare agent 
Walls w1; // First wall
Walls[][] grid;

// Number of columns and rows in the grid
int cols = 11;
int rows = 11;


void setup() {
  size(200,200);
  frameRate(5);
  smooth();
  noStroke();
  
  ac1 = new Agent(width/2,height/2,20,10); // Construct agent
  grid = new Walls[cols][rows];
  //w1 = new Walls(100,100);
  
  for (int i = 0; i < cols; i ++ ) {
    for (int j = 0; j < rows; j ++ ) {
      // Initialize each object
      grid[i][j] = new Walls(i*20,j*20);
    }
  }
}

void draw() {
  //fill(255,122);
  //rect(0,0,width,height);
  background(255);
  for (int y = 0; y<=height; y+=20) {
    for (int x=0; x<=width; x+=20) { 
      point(x,y);
    } 
  }
  
  fill(0);
  ac1.display();
  ac1.move();
  ac1.build();
  
  for (int i = 0; i < cols; i ++ ) {     
    for (int j = 0; j < rows; j ++ ) {
     grid[i][j].display();
    }
  }
  
  //w1.display();
  //w1.construct(2);
  
}




Agent ac1, ac2; // Declare agent 
Walls w1; // First wall
Walls[][] grid;



//String[] compas = {"fill","N", "E", "S", "W"}; 

// Number of columns and rows in the grid
int cols = 11;
int rows = 11;
int cwidth=200;

void setup() {
  randomSeed(2);
  size(300,200);
  frameRate(30);
  smooth();
  noStroke();
  
  ac1 = new Agent(110,110,20,10); // Construct agent
  ac2 = new Agent(30,50,20,10); // Construct agent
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
  fill(200);
  noStroke();
  rect(200,0,100,200); 
  fill(0);
  text("Building blocks", 202, 20);  
  text("No. sheltered", 210, 80);  
  text("Ratio", 240, 140);
  
  fill(0);
  ac1.sense();
  ac1.move();
  ac1.build();
  ac1.display();
  
  /*ac2.sense();
  ac2.move();
  ac2.build();
  ac2.display(); */
  
  for (int i = 0; i < cols; i ++ ) {     
    for (int j = 0; j < rows; j ++ ) {
     grid[i][j].display();
     //grid[i][j].protect();
    }
  }
 
  
}

void keyPressed() {
  if(key == 'p') {noLoop(); }
  if(key == 'c') {loop();}
  if(key == 'n') {redraw();}
}


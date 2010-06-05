Agent ac1, ac2; // Declare agent 
Walls[][] vgrid; // Declare vertical walls 
Walls[][] hgrid; // Declare horizontal walls
Cells[][] cgrid; // Declare Cells



//String[] compas = {"fill","N", "E", "S", "W"}; 

// Number of columns and rows in the grid
int cols = 11;
int rows = 11;
int gridSize=20;

void setup() {
  randomSeed(2);
  size(300,201);
  frameRate(12);
  smooth();
  noStroke();
  
  ac1 = new Agent(3,5,20,10); // Construct agent
  //ac2 = new Agent(30,50,20,10); // Construct agent
  hgrid = new Walls[cols-1][rows]; // Construct horizontal wals
  vgrid = new Walls[cols][rows-1]; // Construct vertical walls 
  
  cgrid = new Cells[cols-1][rows-1] ; // Construct cells
  
  for (int i = 0; i < cols-1; i ++ ) {
    for (int j = 0; j < rows; j ++ ) {
      // Initialize each object
      hgrid[i][j] = new Walls(i,j,true);
    }
  }
  
  for (int i = 0; i < cols; i ++ ) {
    for (int j = 0; j < rows-1; j ++ ) {
      // Initialize each object
      vgrid[i][j] = new Walls(i,j,false);
    }
  }
  
   for (int i = 0; i < cols-1; i ++ ) {
    for (int j = 0; j < rows-1; j ++ ) {
      // Initialize each object
      cgrid[i][j] = new Cells(i,j);
    }
  }
  
}

void draw() {
  //fill(255,122);
  //rect(0,0,width,height);
  background(255);  
  fill(200);
  noStroke();
  rect(200,0,100,201); 
  fill(0);
  text("Building blocks", 202, 20);  
  text("No. sheltered", 210, 80);  
  text("Ratio", 240, 140);
  
  fill(0);
  ac1.sense();
  ac1.move();
  ac1.display();
  ac1.build();

  
  /*ac2.sense();
  ac2.move();
  ac2.build();
  ac2.display(); */
  
  for (int i = 0; i < cols-1; i ++ ) {     
    for (int j = 0; j < rows; j ++ ) {
    hgrid[i][j].display();
    }
  }
  
  for (int i = 0; i < cols; i ++ ) {     
    for (int j = 0; j < rows-1; j ++ ) {
    vgrid[i][j].display();
    }
  }
  
   for (int i = 0; i < cols-1; i ++ ) {     
    for (int j = 0; j < rows-1; j ++ ) {
    cgrid[i][j].display();
    }
  }
 
  
}

void keyPressed() {
  if(key == 'p') {noLoop(); }
  if(key == 'c') {loop();}
  if(key == 'n') {redraw();}
}


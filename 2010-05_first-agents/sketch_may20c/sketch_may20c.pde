// 2D Array of objects
Cell[][] grid; 

// Number of columns and rows in the grid
int cols = 10;
int rows = 10;
int xspeed = 20;




int nblocks = 4; 
int n = 5 ; // for N X N grid
int nsteps =10  ; 
int xpos =0 ; 
int ypos =0 ; 
int xshift = 20;
int yshift = 20;
int i = 0; 
int direction;
int steplength = 1;
String wdirection;
//nsteps =int(random(1,4*n+1)); 

//randomSeed(2);

String[] compas = {"fill","N", "E", "S", "W"}; 


void setup() {
  
  
  size(200, 200);
  background(255);
  noStroke();
  fill(102);
  
    grid = new Cell[cols][rows];

  // The counter variables i and j are also the column and row numbers
  // In this example, they are used as arguments to the constructor for each object in the grid.
  for (int i = 0; i < cols; i ++ ) {
    for (int j = 0; j < rows; j ++ ) {
      // Initialize each object
      grid[i][j] = new Cell(i*20,j*20,20,20,255);
    }
  }
}

void draw() {

  fill(0,15);
  rect(0,0,width,height);
  stroke(0);
  fill(122);
  //rectMode(CENTER); 
  
    for (int i = 0; i < cols; i ++ ) {     
    for (int j = 0; j < rows; j ++ ) {
      // Oscillate and display each object
      // grid[i][j].oscillate();

      //grid[i][j].display();
      //myAgent.drive();
    }}
    
    direction = int(random(1, 5));
    steplength= int(random(1,3));
   
    if ((ypos==0) && (direction==1)) {
    direction = 3;
    }
    
    if ((ypos==height) && (direction==3)) {
    direction = 1;
    }
    
    if ((xpos==width) && (direction==2)) {
    direction = 4;
    }
    
    if ((xpos==0) && (direction==4)) {
    direction = 2;
    }
    
    wdirection = compas[direction];
    
    if (direction == 1) {
    ypos = ypos - yshift*steplength ;
    }
    
    if (direction == 2) {
    xpos = xpos + yshift*steplength ;
    }
    
    if (direction == 3) {
    ypos = ypos + yshift*steplength ;
    }
    
    if (direction == 4) {
    xpos = xpos - xshift*steplength ;
    }
    
    if (xpos<0) { xpos =0 ; }
    if (xpos>width) { xpos =width ; }
    if (ypos<0) { ypos =0 ; }
    if (ypos>height) { ypos =height ; }
      
    fill(122);
    ellipse(xpos,ypos,20,20);
    print(wdirection);
    println(xpos+","+ypos);
//    if (i>nsteps-1) {
//    exit() ; 
//    }
    delay(100) ;
    
}

void mousePressed() {
  noLoop();
}

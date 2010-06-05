
Nest breed1; // initialise Nests

    int gridSize=20;
    int nshelter, nblocks ; 
    int cols = 11 ; 
    int rows = 11 ; 
 

void setup() {
  size(300,201);
  frameRate(30);
  smooth();
  noStroke();

  breed1 = new Nest(2,50,11,11) ; // initalise nest with randomSeed & maximum number of walls
  
}

void draw() {
  background(255);  
  breed1.run() ;
 // breed1.display() ;
}

// Pause and continue controls

void keyPressed() {
  if(key == 'p') {
    noLoop(); 
  }
  if(key == 'c') {
    loop();
  }
  if(key == 'n') {
    redraw();
  }
}





int inum = 1 ;
int jnum = 1; 
Nest[][] breed = new Nest[inum][jnum]; // initialise Nests

int gridSize=20;
int cols = 20 ; 
int rows = 20 ;
int gridEnd; 

void setup() {
    size((cols*gridSize+100+20)*inum-20,(rows*gridSize+20)*jnum-20);  
   pushMatrix();
    scale(400.0/577);
    PImage b;
    b = loadImage("site.jpg");
    image(b, 0, 0);
    popMatrix(); 

  gridEnd= cols*gridSize; 
  frameRate(30);
  //smooth();
  noStroke();

  for(int ii = 0; ii < inum ; ii++) {
    for(int jj = 0; jj < jnum ; jj++) {
      breed[ii][jj] = new Nest(ii+jj,40,20,20,(20+cols*gridSize+100)*jj,(20+rows*gridSize)*ii,ii,jj) ; // initalise nest with randomSeed & maximum number of walls
      //breed2 = new Nest(3,80,11,11,220) ; // initalise nest with randomSeed & maximum number of walls
    }
  }
}

void draw() {
// background(255); 
    fill(200,60);
    rect(gridEnd+1,0,100,200); 
  for(int ii = 0; ii < inum ; ii++) {
    for(int jj = 0; jj < jnum ; jj++) {
      if(breed[ii][jj].nblocks < breed[ii][jj].nmax) { 
        breed[ii][jj].run() ;
        breed[ii][jj].stats() ; 
      }
      breed[ii][jj].display() ; 
    }
  }
  //if(breed1.nblocks==breed1.nmax) { breed1.display() ; } 
  //breed2.run();
  //breed2.display(); 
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
  if(key == 'f') {save("urban"+nfs(second(),2)+".jpg");} 
    
  
}











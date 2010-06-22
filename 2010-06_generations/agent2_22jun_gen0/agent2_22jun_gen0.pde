 
  Generation g1 ; 
  
  int gridSize=20;
  int cols = 10 ; 
  int rows = 10 ;
  int gridEnd, plotEnd; 

void setup() {
  gridEnd= cols*gridSize;
  plotEnd=gridEnd+100; 
  size((plotEnd+20)*min(inum,3)-40,min(ceil(inum/3.0),ceil(plotNum/3))*(rows*gridSize+20)-20);  
  
  frameRate(40);
  noStroke();
  
  g1= new Generation(2); 
  
}

void draw() {
  background(255);  
  g1.run() ;
  }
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













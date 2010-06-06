
int inum = 100 ;
Nest[] breed = new Nest[inum]; // initialise Nests

int gridSize=20;
int cols = 10 ; 
int rows = 10 ;
int gridEnd, plotEnd; 
int nmax=30; 
int xplace, yplace; 
int plotNum = 6 ; 
String[] sheltArray = new String[inum];  
int finNum; 

void setup() {

  gridEnd= cols*gridSize;
  plotEnd=gridEnd+100; 

  size((plotEnd+20)*min(inum,3)-40,min(ceil(inum/3.0),ceil(plotNum/3))*(rows*gridSize+20)-20);  
  frameRate(40);
  //smooth();
  noStroke();

  for(int ii = 0; ii < inum ; ii++) {

    yplace=floor(ii/3.0)*(rows*gridSize+20) ;
    xplace = -20 + (20+plotEnd) * (ii%3) ; 

    breed[ii] = new Nest(ii,nmax,cols,rows,xplace,yplace,ii) ; // initalise nest with randomSeed & maximum number of walls
    //breed2 = new Nest(3,80,11,11,220) ; // initalise nest with randomSeed & maximum number of walls
  }
}

void draw() {
  background(255);  
  finNum=inum;
  for(int ii = 0; ii < inum ; ii++) {
    if(breed[ii].nblocks < breed[ii].nmax) { 
      breed[ii].run() ;
      breed[ii].stats() ; 
    }

    if(ii<plotNum) { 
      breed[ii].display() ; 
    } // only display 9 nests on screen

    if(breed[ii].nblocks==breed[ii].nmax) { 
      sheltArray[ii]=nf(breed[ii].nshelter,2); 
      finNum--; 
      //saveStrings("breed"+ii+"histBuildArray.txt", breed[ii].ac1.histBuildArray) ; 
    } 

    if(finNum==0) {
      noLoop();
      saveStrings("sheltArray"+inum+".txt", sheltArray) ;  
      println("Done");   
    }    
  }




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
}













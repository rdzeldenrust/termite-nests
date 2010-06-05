class Agent {
  int x,y, step, mS, r ;
  int mStep; 
  int nstep=0;
  int nblock,nshelter; 
  int imin,imax,jmin,jmax;
  int i,j;
  int moveDir, buildDir;
  int stepDirection;
  int stepLength;
  int[] moveArray = new int[0];  
  int[] buildArray = new int[0];  
  
  int xleft, xright, ytop, ybottom; 
 
  // Make constructor
  Agent(int ipos, int jpos, int stepSize, int stepMaximum) {
    x = ipos*gridSize+gridSize/2;
    y = jpos*gridSize+gridSize/2;
    step = stepSize; 
    mStep = int(random(stepMaximum));
  }
  
  void sense() {
    
  // What direction is available to move/build?
  // detect surroundings (should be global though) 
  i=(x-gridSize/2)/gridSize;
  j=(y-gridSize/2)/gridSize;
  xleft=x-gridSize/2;
  xright=x+gridSize/2;
  ytop=y-gridSize/2;
  ybottom=y+gridSize/2;
  
  
  // What already is built?
   buildArray = new int[0];
  if (hgrid[i][j].built==false ) { buildArray = append(buildArray,0) ; } // North
  if (vgrid[i+1][j].built==false) { buildArray = append(buildArray,3) ; } // East
  if (hgrid[i][j+1].built==false) { buildArray = append(buildArray,1) ; } // South
  if (vgrid[i][j].built==false) { buildArray = append(buildArray,2) ; } // West
  
  // Where can we move?
   moveArray = new int[0];
  if (j>0) { moveArray = append(moveArray,0) ; } // North
  if (i>0) { moveArray = append(moveArray,3) ; } // West
  if (i<cols-2) { moveArray = append(moveArray,1) ; } // East
  if (j<rows-2) { moveArray = append(moveArray,2) ; } // South
    
    
   bug(x,y,220); //display bug at beginning of timestep

}
  
  
  
  void move() {
    if(nstep<mStep) { 
     
    // Move the bug a step in a random direction 
    //if(moveArray.length >0) { // if there is more than one option
    r = int(random(0,moveArray.length)); // take random value of moveArray
    moveDir = moveArray[r];//int(random(0,4)) select moveArray value
    stepLength= 1;//int(random(1,3));
    
    if (moveDir == 0) { y -= step*stepLength ;  }
    if (moveDir == 1) { x += step*stepLength ;  }
    if (moveDir == 2) { y += step*stepLength ;  }
    if (moveDir == 3) { x -= step*stepLength ;  }
 
    nstep++; 
    }
}
  
   void build(){
    if(nstep==mStep) {
      sense();
      if((buildArray.length >1) && (nblock< 50)) { // if there is more than one option
      r = int(random(0,buildArray.length)); // take random value of buildArray
      buildDir = buildArray[r]; // select buildArray value

      if(buildDir==0) { // North 
        hgrid[i][j].construct() ; 
      }
      
      if(buildDir==1) { // East
         vgrid[i+1][j].construct() ; 
      }
      
      if(buildDir==2) { // South
         hgrid[i][j+1].construct() ; 
      }
      
      if(buildDir==3) { // West
         vgrid[i][j].construct() ; 
      }
      
      delay(300);
      nblock++ ; 
      }
      nstep=0;
      }
  } 
  
  void display() { 
  bug(x,y,0); // display bug itself
  
  // display parameters influenced by agent outside of environment
  text(nblock,250,40) ;
  text(nshelter,250,100);  
  if(nblock>0) { text(nshelter/float(nblock),250,160); }
  }
  
  
  // construction of bug shape below
  void bug(float x, float y, int c) {
  
  fill(c);  
  stroke(c);
  ellipse(x,y,10,16);
  strokeWeight(1);
  noFill();
  beginShape();
  vertex(x-9,y-10);
  vertex(x-7,y-2);
  vertex(x+7,y-2);
  vertex(x+9,y-10);
  endShape();
  
  beginShape();
  vertex(x-9,y+10);
  vertex(x-7,y+2);
  vertex(x+7,y+2);
  vertex(x+9,y+10);
  endShape();
  }
  
}


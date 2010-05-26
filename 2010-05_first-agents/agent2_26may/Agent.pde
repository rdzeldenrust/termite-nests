class Agent {
  int x,y, step, mS ;
  int mStep; 
  int nstep=0;
  int imin,imax,jmin,jmax;
  int moveDir, buildDir;
  int stepDirection;
  int stepLength;
  
 
  
  Agent(int xpos, int ypos, int stepSize, int stepMaximum) {
    x = xpos;
    y = ypos; 
    step = stepSize; 
    mStep = int(random(stepMaximum));
  }
  
  void sense() { 
  // What are the neighbouring grid points?
  imin=(x-10)/20;
  imax=(x+10)/20;
  jmin=(y-10)/20;
  jmax=(y+10)/20;
  
  // What direction is available to move/build?
  // moveArray = {0,1,2,3};   // Make moveArray 
  
  // What already is built?
  //avDir=xgrid[imin][imax].built; // Drop built + edge directions
  }
  
  
  void move() {
    if(nstep<mStep) {
      
    // Move the bug a step in a random direction 
    moveDir = int(random(0, 4)); // r = int(random(0,moveArray.length+1)); // take random value of moveArray
    //moveDir = moveArray[r]; // select moveArray value
    stepLength= 1;int(random(1,3));
    
    if (moveDir == 0) { y -= step*stepLength ;  }
    if (moveDir == 1) { x += step*stepLength ;  }
    if (moveDir == 2) { y += step*stepLength ;  }
    if (moveDir == 3) { x -= step*stepLength ;  }
    
    // Make sure the bug does not leave the screen
    if (x<10) { x =10 ; }
    if (x>width-10) { x =width-10 ; }
    if (y<10) { y =10 ; }
    if (y>height-10) { y =height-10 ; }
    
    nstep++; 
    //println("x="+x+", y="+y);
    // Construct here
    }
}
  
  void build(){
    if(nstep==mStep) {
      buildDir=int(random(0,4));
      //println(dir);
      if(buildDir==0) { grid[imin][jmin].construct(1);  }
      if(buildDir==1) { grid[imax][jmax].construct(0);  }
      if(buildDir==2) { grid[imax][jmax].construct(3);  }
      if(buildDir==3) { grid[imin][jmin].construct(2);  }
     //delay(300);
      nstep=0;
    }
  }
  
  void display() { 
  bug(x,y);
  }
  
  void bug(float x, float y) {
  
  fill(0);
  ellipse(x,y,10,16);
  stroke(0);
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


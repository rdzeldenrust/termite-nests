class Agent {
  int x,y, step, mS, r ;
  int mStep; 
  int nstep=0;
  int nblock,nshelter; 
  int imin,imax,jmin,jmax;
  int moveDir, buildDir;
  int stepDirection;
  int stepLength;
  int[] moveArray = new int[0];  
 
  // Make constructor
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
  //moveArray = {0,1,2,3};   // Make moveArray 
  
  // What already is built?
  moveArray = new int[0];
  if ((grid[imin][jmin].built[1]==false) && (jmin !=0)) { moveArray = append(moveArray,0) ; }
  if ((grid[imin][jmin].built[2]==false) && (imin !=0)) { moveArray = append(moveArray,3) ; }
  if ((grid[imax][jmax].built[0]==false) && (imax <= cols)) { moveArray = append(moveArray,1) ; }
  if ((grid[imax][jmax].built[3]==false) && (jmax <= rows)) { moveArray = append(moveArray,2) ; }
  
   if(nblock==19) { println(imax+jmax) ; }
  /*if (moveArray.length == 0) {
    println("imin = "+imin+", "+"jmin = "+jmin);
    println("imax = "+imax+", "+"jmax = "+jmax);
        } */
        
  fill(136);
  //ellipse(20*imin,20*jmin,5,5);
   //ellipse(20*imax,20*jmax,5,5);
   bug(x,y,220);

}
  
  
  
  void move() {
    if(nstep<mStep) { 
     
      
    // Move the bug a step in a random direction 
    // moveDir = int(random(0, 4));
    //if(moveArray.length >0) { // if there is more than one option
    r = int(random(0,moveArray.length)); // take random value of moveArray
    moveDir = int(random(0,4));//moveArray[r]; // select moveArray value
    stepLength= 1;//int(random(1,3));
    
    if (moveDir == 0) { y -= step*stepLength ;  }
    if (moveDir == 1) { x += step*stepLength ;  }
    if (moveDir == 2) { y += step*stepLength ;  }
    if (moveDir == 3) { x -= step*stepLength ;  }
    
    // Make sure the bug does not leave the screen
    
    if (x<10) { x =10 ; }
    if (x>cwidth-10) { x =cwidth-10 ; }
    if (y<10) { y =10 ; }
    if (y>height-10) { y =height-10 ; }
    
   

    if(nblock==19) {   println("x="+x+", y="+y); }
    // Construct here
    //}
    nstep++; 
    }
}
  
  int build(){
    if(nstep==mStep) {
      sense();
      if((moveArray.length >1) && (nblock< 50)) { // if there is more than one option
      r = int(random(0,moveArray.length)); // take random value of moveArray
      buildDir = moveArray[r]; // select moveArray value
      //println(dir);
      if(buildDir==0) { 
      grid[imin][jmin].construct(1);
      grid[imax][jmin].construct(3);
      }
      
      if(buildDir==1) { 
        grid[imax][jmax].construct(0);
        grid[imax][jmin].construct(2);
        // Make shelter
        if(imax<rows-1) {
          if(grid[imax][jmin].shelter == false) {
            grid[imax][jmin].protect();
            nshelter++;
          }
        }
        if(imax<rows-2) { 
          if(grid[imax+1][jmin].shelter==false) {
            grid[imax+1][jmin].protect();   
            nshelter++ ; 
          }
        }
      }
      
      if(buildDir==2) { 
      grid[imax][jmax].construct(3);
      grid[imin][jmax].construct(1);
      }
      if(buildDir==3) { 
      grid[imin][jmin].construct(2); 
      grid[imin][jmax].construct(0); 
      if(grid[imin][jmin].shelter == false) {
        grid[imin][jmin].protect();
        nshelter++;
      }
      if(grid[imax][jmin].shelter == false) {
       grid[imax][jmin].protect();
        nshelter++;
      }
      }
      //delay(300);
      nblock++ ; 
      println(nblock);
      }
      nstep=0;
      }
      return nblock;
  }
  
  void display() { 
  bug(x,y,0);
  text(nblock,250,40) ;
  text(nshelter,250,100);  
  if(nblock>0) { text(nshelter/float(nblock),250,160); }
  }
  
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


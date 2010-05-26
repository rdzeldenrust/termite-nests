class Agent {
  int x,y, step, mS ;
  int mStep; 
  int nstep=0;
  int imin,imax,jmin,jmax;
  int dir;
  int stepDirection;
 
  
  Agent(int xpos, int ypos, int stepSize, int stepMaximum) {
    x = xpos+10;
    y = ypos+10; 
    step = stepSize; 
    mStep = int(random(stepMaximum));
  }
  
  void move() {
    if(nstep<mStep) {
      
    // Move the bug a step in a random direction 
    y+= step * int(random(-2,2));
    x+= step*int(random(-2,2));
    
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
      dir=int(random(0,4));
      imin=(x-10)/20;
      imax=(x+10)/20;
      jmin=(y-10)/20;
      jmax=(y+10)/20;
      //println(dir);
      if(dir==0) {
      grid[imin][jmin].construct(1);
      }
      if(dir==1) {
      grid[imax][jmax].construct(0);
      }
      if(dir==2) {
      grid[imax][jmax].construct(3);
      }
      if(dir==3) {
      grid[imin][jmin].construct(2);
      }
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


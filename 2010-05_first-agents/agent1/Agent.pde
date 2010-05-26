class Agent {
  float x,y, step, mS ;
  int mStep; 
  int nstep=0;
 
  
  Agent(float xpos, float ypos, float stepSize, int stepMaximum) {
    x = xpos+10;
    y = ypos+10; 
    step = stepSize; 
    mStep = stepMaximum;
  }
  
  void move() {
    if(nstep<mStep) {
    y+= step*int(random(-2,2));
    x+= step*int(random(-2,2));
    nstep++; 
    println(x+","+y);
    if(nstep==7){
    w1.construct(3);
    }
    if(nstep==2){
    w1.construct(0);
    }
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


class Agent { 
  color c;
  float xpos;
  float ypos;
  float xspeed;

  // The Constructor is defined with arguments.
  Agent(color tempC, float tempXpos, float tempYpos, float tempXspeed) { 
    c = tempC;
    xpos = tempXpos;
    ypos = tempYpos;
    xspeed = tempXspeed;
  }
  
    void display() {
    stroke(0);
    fill(c);
    rectMode(CENTER);
    rect(xpos,ypos,20,20);
  }

  void drive() {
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
  }
}

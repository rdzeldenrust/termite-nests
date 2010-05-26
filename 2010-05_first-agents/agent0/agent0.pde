Agent ac1; // Declare agent 

int agentSize = 10; 

void setup() {
  size(200,200);
  smooth();
  noStroke();
  ac1 = new Agent(width/2,height/2,5); // Construct agent
  frameRate(5);
}

void draw() {
  fill(0,122);
  rect(0,0,width,height);
  fill(255);
  ac1.display();
  ac1.move();
}

class Agent {
  float x,y, step; 
  
  Agent(float xpos, float ypos, float stepSize) {
    x = xpos;
    y = ypos; 
    step = stepSize; 
  }
  
  void move() {
    y+= step*random(-2,2);
    x+= step*random(-2,2);
  }
    
  void display() { 
    ellipse(x,y,agentSize, agentSize);
  }
}

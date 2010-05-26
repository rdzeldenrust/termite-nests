Agent ac1; // Declare agent 
Walls w1; // First wall

int agentSize = 20; 

void setup() {
  size(200,200);
  smooth();
  noStroke();
  ac1 = new Agent(width/2,height/2,20,10); // Construct agent
  w1 = new Walls(100,100);
  frameRate(5);
}

void draw() {
  //fill(255,122);
  //rect(0,0,width,height);
  background(255);
  for (int y = 0; y<=height; y+=20) {
    for (int x=0; x<=width; x+=20) { 
      point(x,y);
    } 
  }
  
  fill(0);
  ac1.display();
  ac1.move();
  w1.display();
  //w1.construct(2);
  
}




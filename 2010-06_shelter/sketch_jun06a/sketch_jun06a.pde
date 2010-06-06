// Dynamic Rain - Simple

float speed = 0.61;
RainSystem t;

void setup()
{
  size(200,200);
  smooth();
  t = new RainSystem();
}

void draw()
{
  background(0);
  t.draw();
}

class Drop
{
  float x, y;
  boolean alive;
  Drop(float X, float Y)
  {
    alive = true;
    x = X;
    y = Y;
  }
  
  void update()
  {
    y += speed;
    if(x < 0 || x >= width || y < 0 || y >= height) alive = false;
  }
  
  void draw()
  {
    update();
    noStroke();
    fill(255);
    ellipse(x,y,2,5);
  }
}

class RainSystem
{
  int n = 0;
  Drop[] drops;
  RainSystem()
  {
    drops = new Drop[n];
    addDrop(random(width),0);
  }
  
  void addDrop(float X, float Y)
  {
    Drop[] tmp = new Drop[n+1];
    arraycopy(drops,0,tmp,0,n);
    drops = tmp;
    drops[n++] = new Drop(X,Y);
  }
  
  void draw()
  {
    for(int i = 0; i < drops.length; i++)
	if(drops[i].alive) drops[i].draw();
  }
}

void keyPressed()
{
  if(key==' ') t.addDrop(random(width-1),0);
}


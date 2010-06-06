class Walls {

  int x,y; // 
 // boolean north, east, south, west; //
  boolean built = false ; 
  int ipos, jpos;
  int xleft, xright, ytop, ybottom; 
  boolean hor;
    
  // Walls constructor
  Walls(int ipos, int jpos, boolean horiz) {
    x = ipos*gridSize+gridSize/2;
    y = jpos*gridSize+gridSize/2;
    xleft=x-gridSize/2;
    xright=x+gridSize/2;
    ytop=y-gridSize/2;
    ybottom=y+gridSize/2;
    hor=horiz;
   } 

   void display() { 
     fill(20);
    if (built==true) { 
      noStroke();
      fill(212,144,19);
      if(hor==true) { rect(xleft,ytop,20,5); }
      if(hor==false) { rect(xleft,ytop,5,10); }
    }  
   }

   void construct() {
     built=true; 
   }
   
   // make wall, window, door    
}

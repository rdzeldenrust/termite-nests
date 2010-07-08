class Walls {

  int x,y; // 
 // boolean north, east, south, west; //
  boolean built = false ; 
  int ipos, jpos;
  int xleft, xright, ytop, ybottom; 
  boolean hor;
  int cellColor;
    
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
    if (built==true) { 
      if(hor==true) { 
      line(xleft,ytop,xright,ytop); }
      if(hor==false) { 
      line(xleft,ytop,xleft,ybottom); }
    }  
   }

   void construct() {
     built=true; 
     cellColor = tempNB;
   }
   
   // make wall, window, door    
}

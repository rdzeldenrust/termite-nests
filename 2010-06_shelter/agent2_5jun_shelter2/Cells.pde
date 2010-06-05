class Cells {

  int x,y; // 
 // boolean north, east, south, west; //
  //boolean[] built = {false, false, false, false} ; 
  boolean shelter = false ;
  //int diam = 2 ; 
  int i, j;
  int xleft, xright, ytop, ybottom; 
  //int nshelter;
    
  // Walls constructor
  Cell(int ipos, int jpos) {  
    x = ipos*gridSize+gridSize/2;
    y = jpos*gridSize+gridSize/2;
    xleft=x-gridSize/2;
    xright=x+gridSize/2;
    ytop=y-gridSize/2;
    ybottom=y+gridSize/2;
    }
    
   void display() {
 
     // if there is a wall in the sheltered direction, the cell will be coloured grey      
     //if (shelter==true) { 
     fill(122,60);
     noStroke();
     rect(xleft,ytop,xright,ybottom) ;    
     
   }
       
}

class Cells {

  float x,y; // 
 // boolean north, east, south, west; //
  //boolean[] built = {false, false, false, false} ; 
  boolean shelter = false ;
  //int diam = 2 ; 
  int ipos, jpos;
  //int nshelter;
    
  // Walls constructor
  Cell(int xpos, int ypos) {
    x = xpos;
    y = ypos;
    ipos=xpos/20;
    jpos=ypos/20;
    
   void display() {
 
     // if there is a wall in the sheltered direction, the cell will be coloured grey      
     //if (shelter==true) { 
     fill(122,60);
     noStroke();
     rect(x,y,20,20);
     stroke(0);
     
   }
  
   }     
}

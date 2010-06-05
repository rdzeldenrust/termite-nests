class Walls {

  float x,y; // 
 // boolean north, east, south, west; //
  boolean[] built = {false, false, false, false} ; 
  boolean shelter = false ;
  int diam = 2 ; 
  int ipos, jpos;
  int nshelter;
    
  // Walls constructor
  Walls(int xpos, int ypos) {
    x = xpos;
    y = ypos;
    ipos=xpos/20;
    jpos=ypos/20;
 /* , boolean northTemp , boolean eastTemp, boolean southTemp, boolean westTemp
 north = northTemp;
    east = eastTemp;
    south = southTemp;
    west = westTemp; */
   } 

   void display() {
     fill(0);  
    point(x,y);
    
     if (built[0]==true) {  
     line(x,y, x,y-10);
     }
     if (built[1]==true) {
     line(x,y, x+10,y);
     }
     if (built[2]==true) {
     line(x,y, x,y+10);
     }
     if (built[3]==true) {
     line(x,y, x-10,y);
     }
     if (shelter==true) { 
     fill(122,60);
     noStroke();
     rect(x,y,20,20);
     stroke(0);
     }
   }
   
   void construct(int dir) {
     built[dir]=true; 
   }
   
   void protect() {
       shelter=true;
     /*  if ((grid[ipos-1][jpos].built[sheltdir]==true) || (grid[ipos][jpos].built[sheltdir]==true)) {
       fill(122,60);
       noStroke();
       rect(x,y,20,20);
       stroke(0); 
       
       } */
   }     
}

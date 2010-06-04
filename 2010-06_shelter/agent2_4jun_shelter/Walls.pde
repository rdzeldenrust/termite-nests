class Walls {

  float x,y; // 
 // boolean north, east, south, west; //
  boolean[] built = {false, false, false, false} ; 
  int diam = 2 ; 
    
  // Walls constructor
  Walls(float xpos, float ypos) {
    x = xpos;
    y = ypos;
 /* , boolean northTemp , boolean eastTemp, boolean southTemp, boolean westTemp
 north = northTemp;
    east = eastTemp;
    south = southTemp;
    west = westTemp; */
   } 

   void display() {
     fill(0);  
    // ellipse(x,y,diam,diam);
    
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
   }
   
   void construct(int dir) {
     built[dir]=true; 
   }
   
   void shelter(int     
}

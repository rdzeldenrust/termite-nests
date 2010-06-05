class Cells {

  int x,y; // 
  boolean shelter = false ;
  //int diam = 2 ; 
  int i, j;
  int xleft, xright, ytop, ybottom;
  int jup,jdown,ileft,iright ;
  int nRange, eRange, sRange, wRange = 0 ; 
  boolean nShelter, eShelter, sShelter, wShelter = false ;
  int cfill;
  //int nshelter;
    
  // Walls constructor
  Cells(int ipos, int jpos) {  
    x = ipos*gridSize+gridSize/2;
    i=ipos;
    j=jpos;
    y = jpos*gridSize+gridSize/2;
    xleft=x-gridSize/2;
    xright=x+gridSize/2;
    ytop=y-gridSize/2;
    ybottom=y+gridSize/2;
    }
   
   void assess() { 

 // if there is a wall in the sheltered direction, the cell will be coloured grey  
     wRange = 1; // range of shelter from West
     nRange = 1; // range of shelter from North
     eRange = 1; // range of shelter from East
     sRange = 1; // range of shelter from South
     
     cfill= 100;  
     
     jup=j-0;
     jdown=rows-j-(sRange-1);
     ileft=i-0;
     iright=cols-i-(eRange-1);
     
     for(int it=0; it < min(jup,nRange ) ; it++) {
      if(hgrid[i][j-it].built==true) {
        nShelter=true ; // partial shelter from North
       }
     }
     
     for(int it=0; it<min(iright,eRange); it++) {
       if(vgrid[i+it+1][j].built==true) {
         eShelter=true ; // partial shelter from East
       }
     }
     
     for(int it=0; it<min(jdown,sRange); it++) {
       if(hgrid[i][j+it+1].built==true) {
         sShelter=true ; // partial shelter from South
       }
     }
     
     for(int it=0; it<min(ileft,wRange); it++) {
       if(vgrid[i-it][j].built==true) {
         wShelter=true ; // partial shelter from West
         cfill=100/(wRange-it) ;
       }
     }
     //
     // partial or full shelter necessary? 
     if((wShelter==true) && (nShelter==true) && (sShelter==true) && (eShelter==true)) { 
       shelter=true ; 
     }
     
     /*if(i>0) { 
     if((cgrid[i-1][j].wShelter==true) && (vgrid[i][j].built==false)) { shelter=true; } ;
     }*/      
     
     
   }
      
   void display() {
     
     if (shelter==true) { 
       fill(cfill,60);
       noStroke();
       rect(xleft,ytop,gridSize,gridSize) ;    
     }
   }
       
}

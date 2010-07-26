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
  int bI, genN;
  int cpher,tblocks; 
  float tcell; 
  float co2_cell;
  //int nshelter;

  // Walls constructor
  Cells(int ipos, int jpos, int breedI, int generN ) {  
    x = ipos*gridSize+gridSize/2;
    i=ipos;
    j=jpos;
    bI = breedI;
    genN = generN;
    y = jpos*gridSize+gridSize/2;
    xleft=x-gridSize/2;
    xright=x+gridSize/2;
    ytop=y-gridSize/2;
    ybottom=y+gridSize/2;
  }

  void assess() { 

    // if there is a wall in the sheltered direction, the cell will be coloured grey  
    wRange = 2; // range of shelter from West
    nRange = 0; // range of shelter from North
    eRange = 0; // range of shelter from East
    sRange = 0; // range of shelter from South

    cfill= 100;  
    
    if (shelter==true) { 
      tcell=gen[genN].breed[bI].tIn;
      co2_cell=gen[genN].breed[bI].co2_int;  

    } 
    else {
       tcell=gen[genN].breed[bI].tExt;
       co2_cell=gen[genN].breed[bI].co2_ext;
      //if(i>2) { tcell = 20; }
    } 

    jup=j-0;
    jdown=rows-j-(sRange-1);
    ileft=i-0;
    iright=cols-i-(eRange-1);

    for(int it=0; it < min(jup,nRange ) ; it++) {
      if(gen[genN].breed[bI].hgrid[i][j-it].built==true) {
        nShelter=true ; // partial shelter from North
      }
    }

    for(int it=0; it<min(iright,eRange); it++) {
      if(gen[genN].breed[bI].vgrid[i+it+1][j].built==true) {
        eShelter=true ; // partial shelter from East
      }
    }

    for(int it=0; it<min(jdown,sRange); it++) {
      if(gen[genN].breed[bI].hgrid[i][j+it+1].built==true) {
        sShelter=true ; // partial shelter from South
      }
    }

    for(int it=0; it<min(ileft,wRange); it++) {
      if(gen[genN].breed[bI].vgrid[i-it][j].built==true) {
        wShelter=true ; // partial shelter from West
        cfill=100  /(wRange-it) ;
      }
    }

    // partial or full shelter necessary? 
    if((wShelter==true) || (nShelter==true) || (sShelter==true) || (eShelter==true)) { 
      // shelter=true ; 
    }
  }

  void feedback() { // plant pheromones
    cpher=cpher+1; // if this function is called, the pheromone concentration increases by 1
    tblocks=gen[genN].breed[bI].nblocks ; // 
  }

  void display() {

    if(tcell>20) {
      fill(255,255-(tcell-20)*10,255-(tcell-20)*10);
    } else { 
      fill(255+(tcell-22)*10,255+(tcell-22)*10,255,80);
    }
      
    // if shelter is false
    noStroke();

    rect(xleft,ytop,gridSize,gridSize) ;       
    fill(0);       


    if(gen[genN].breed[bI].nblocks==tblocks+2) {
      cpher=0 ; // pheromone disappears after two building steps
    }

    if (cpher>0) {
      stroke(255,0,255);
      fill(255,0,255,80);
      ellipse(xleft+10,ytop+10,cpher*5,cpher*5);
    }

  }
}



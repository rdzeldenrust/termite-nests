class Walls {

  int x,y; // 
  // boolean north, east, south, west; //
  boolean built = false ; 
  int ipos, jpos;
  int i,j;
  int xleft, xright, ytop, ybottom; 
  boolean hor;
  int cellColor;
  int genN, bI;
  int oncecounter=2;

  // Walls constructor
  Walls(int ipos, int jpos, boolean horiz, int breedI, int generN) {
    x = ipos*gridSize+gridSize/2;
    y = jpos*gridSize+gridSize/2;
    xleft=x-gridSize/2;
    xright=x+gridSize/2;
    ytop=y-gridSize/2;
    ybottom=y+gridSize/2;   
    i=xleft/gridSize;
    j=ytop/gridSize;
    hor=horiz;
    bI = breedI;
    genN = generN;
  } 

  void display() { 
    if (built==true) { 
      if(hor==true) { 
        line(xleft,ytop,xright,ytop); 
      }
      if(hor==false) { 
        line(xleft,ytop,xleft,ybottom); 
      }
    }  
  }

  void construct() {
    built=true; 
    oncecounter=oncecounter-1;
    if((hor==false) && (oncecounter>0)) {
    
    if((i>0) && (j>-1)) {    gen[genN].breed[bI].cgrid[i-1][j].feedback(); } // MIDDLE
    if((i<rows) && (j>-1)) { gen[genN].breed[bI].cgrid[i][j].feedback(); } //agent's cell receives pheromones
    
    if((i>0) && (j>0)) {    gen[genN].breed[bI].cgrid[i-1][j-1].feedback(); } // TOP
    if((i<rows) && (j>0)) { gen[genN].breed[bI].cgrid[i][j-1].feedback(); } //agent's cell receives pheromones
    
    if((i>0) && (j<cols-1)) {    gen[genN].breed[bI].cgrid[i-1][j+1].feedback(); } // BOTTOM
    if((i<rows) && (j<cols-1)) { gen[genN].breed[bI].cgrid[i][j+1].feedback(); } //agent's cell receives pheromones
    
    }
    
        if((hor==true) && (oncecounter>0)) {
    
    if((i>-1) && (j<cols)) {    gen[genN].breed[bI].cgrid[i][j].feedback(); } // MIDDLE
    if((i>-1) && (j>0)) { gen[genN].breed[bI].cgrid[i][j-1].feedback(); } //agent's cell receives pheromones
    
    if((i>0) && (j<cols)) {    gen[genN].breed[bI].cgrid[i-1][j].feedback(); } // LEFT
    if((i>0) && (j>0)) { gen[genN].breed[bI].cgrid[i-1][j-1].feedback(); } //agent's cell receives pheromones
    
    if((i<rows-1) && (j<cols)) {    gen[genN].breed[bI].cgrid[i+1][j].feedback(); } // RIGHT
    if((i<rows-1) && (j>0)) { gen[genN].breed[bI].cgrid[i+1][j-1].feedback(); } //agent's cell receives pheromones
    
    }


  }

  // make wall, window, door    
}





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
  boolean pheromon=false;
  float layers; 
  float laycount;
  float heatloss,co2loss; 
  int uwall=4;
  float co2_wall=0.02;
  float extcount, t_ext,co2_ext; 
  float co2_laycount,co2count;
  int nlayer; 
 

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
          stroke(255,0,0);
    if (built==true) {

      //stroke(0);
      strokeWeight(layers/uwall);
      stroke(255-layers,0,0) ;
      if(hor==true) {     
        line(xleft,ytop,xright,ytop); 
      }
      if(hor==false) { 
        line(xleft,ytop,xleft,ybottom); 
      }
      strokeWeight(1);
    }  
  }

  void transfer() { // calculate heat & gas transfers
    if (built==true) {
      // measure heat loss through wall 

      laycount=uwall/layers;
      co2_laycount=(co2_wall/layers);
      
      
      if(hor==true) {
      t_ext=min(gen[genN].breed[bI].cgrid[i][j-1].tcell,gen[genN].breed[bI].cgrid[i][j].tcell) ; // determine outside temperature
      co2_ext=min(gen[genN].breed[bI].cgrid[i][j-1].co2_cell,gen[genN].breed[bI].cgrid[i][j].co2_cell) ; // determine gas concentration
      } else {
      t_ext=min(gen[genN].breed[bI].cgrid[i-1][j].tcell,gen[genN].breed[bI].cgrid[i][j].tcell) ; // determine outside temperature 
      co2_ext=min(gen[genN].breed[bI].cgrid[i-1][j].co2_cell,gen[genN].breed[bI].cgrid[i][j].co2_cell) ; // determine outside temperature 
      }

      co2loss=(gen[genN].breed[bI].co2_int-co2_ext)*co2_wall/layers;
      heatloss=(gen[genN].breed[bI].tIn-t_ext)*uwall/layers;
      extcount=t_ext*uwall/layers; 
      co2count=co2_ext*co2_wall/layers;
    }
  }


  void construct(int templayer) {
    nlayer=templayer;
    built=true; 
    layers=layers+templayer; // add a layer
    oncecounter=oncecounter-1;
    if(pheromon==true) { // if the pheromone mechanism activated ; 
      if((hor==false) && (oncecounter>0)) {

        if((i>0) && (j>-1)) {    
          gen[genN].breed[bI].cgrid[i-1][j].feedback(); 
        } // MIDDLE
        if((i<rows) && (j>-1)) { 
          gen[genN].breed[bI].cgrid[i][j].feedback(); 
        } //agent's cell receives pheromones

        if((i>0) && (j>0)) {    
          gen[genN].breed[bI].cgrid[i-1][j-1].feedback(); 
        } // TOP
        if((i<rows) && (j>0)) { 
          gen[genN].breed[bI].cgrid[i][j-1].feedback(); 
        } //agent's cell receives pheromones

        if((i>0) && (j<cols-1)) {    
          gen[genN].breed[bI].cgrid[i-1][j+1].feedback(); 
        } // BOTTOM
        if((i<rows) && (j<cols-1)) { 
          gen[genN].breed[bI].cgrid[i][j+1].feedback(); 
        } //agent's cell receives pheromones

      }

      if((hor==true) && (oncecounter>0)) {

        if((i>-1) && (j<cols)) {    
          gen[genN].breed[bI].cgrid[i][j].feedback(); 
        } // MIDDLE
        if((i>-1) && (j>0)) { 
          gen[genN].breed[bI].cgrid[i][j-1].feedback(); 
        } //agent's cell receives pheromones

        if((i>0) && (j<cols)) {    
          gen[genN].breed[bI].cgrid[i-1][j].feedback(); 
        } // LEFT
        if((i>0) && (j>0)) { 
          gen[genN].breed[bI].cgrid[i-1][j-1].feedback(); 
        } //agent's cell receives pheromones

        if((i<rows-1) && (j<cols)) {    
          gen[genN].breed[bI].cgrid[i+1][j].feedback(); 
        } // RIGHT
        if((i<rows-1) && (j>0)) { 
          gen[genN].breed[bI].cgrid[i+1][j-1].feedback(); 
        } //agent's cell receives pheromones

      }
    }

  }

  // make wall, window, door    
}







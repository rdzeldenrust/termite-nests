class Nest {

  // initialise parameters
  Agent ac1 ; // Declare agent 
  Walls[][] vgrid ; // Declare vertical walls 
  Walls[][] hgrid ; // Declare horizontal walls
  Cells[][] cgrid ; // Declare Cells
  int rs; 
  int nmax; 
  
  // Number of columns and rows in the grid



    // Constructor
  Nest(int tempRs, int tempNmax, int tempCols, int tempRows) {
    rs = tempRs ; 
    nmax = tempNmax ;   
    randomSeed(rs) ; 
    cols=tempCols ; 
    rows=tempRows ; 
  
    // Construct Agent, Walls & Cells 

    hgrid = new Walls[cols-1][rows]; // Construct horizontal wals
    vgrid = new Walls[cols][rows-1]; // Construct vertical walls 
    cgrid = new Cells[cols-1][rows-1] ; // Construct cells
    ac1 = new Agent(3,5,20,10); // Construct agent

    for (int i = 0; i < cols-1; i ++ ) {
      for (int j = 0; j < rows; j ++ ) {
        // Initialize each object
        hgrid[i][j] = new Walls(i,j,true);
      }
    }

    for (int i = 0; i < cols; i ++ ) {
      for (int j = 0; j < rows-1; j ++ ) {
        // Initialize each object
        vgrid[i][j] = new Walls(i,j,false);
      }
    }

    for (int i = 0; i < cols-1; i ++ ) {
      for (int j = 0; j < rows-1; j ++ ) {
        // Initialize each object
        cgrid[i][j] = new Cells(i,j);
      }
    } 
  } 

  // do a nest-run: run Agents, Walls & Cells 
  void run() {

    // Agents
    ac1.sense();
    ac1.move();
    ac1.build();
    ac1.display();  

    // Walls 
    nblocks=0;
    for (int i = 0; i < cols-1; i ++ ) {     
      for (int j = 0; j < rows; j ++ ) {
        hgrid[i][j].display();
        if (hgrid[i][j].built==true) {
          nblocks++; 
        }
      }
    }

    for (int i = 0; i < cols; i ++ ) {     
      for (int j = 0; j < rows-1; j ++ ) {
        vgrid[i][j].display();
        if (vgrid[i][j].built==true) {
          nblocks++; 
        }    
      }
    }

    // Cells 

    nshelter = 0 ; 
    for (int i = 0; i < cols-1; i ++ ) {     
      for (int j = 0; j < rows-1; j ++ ) {
        cgrid[i][j].assess();    
        cgrid[i][j].display();
        if (cgrid[i][j].shelter==true) { 
          nshelter++ ; 
        } 
      }
    } 

  } 

  // calculate statistics

  void stats() { 

  }

  // display

  void display() { 

    // Update information 

    fill(200,60);
    noStroke();
    rect(201,0,100,201); 
    fill(0);
    text("Building blocks", 202, 20);  
    text("No. sheltered", 210, 80);  
    text("Ratio", 240, 140);

    fill(0);
    text(nblocks,250,40) ; // Number of blocks
    text(nshelter,250,100); // Number of cells sheltered
    if(nblocks>0) { 
      text(nshelter/float(nblocks),250,160); 
    } // Ratio of sheltered cells / no of building blocks
    
    if(nblocks==nmax) { 
      noLoop();
      save("agent2_5jun_shelter_seed"+rs+"max"+nmax+"extraN.jpg");
      /*for (int ss = 0; ss < ac1.histBuildArray.length; ss ++) { 
       print(ac1.histBuildArray[ss]+",") ;
       }*/
    } 
  } 
}







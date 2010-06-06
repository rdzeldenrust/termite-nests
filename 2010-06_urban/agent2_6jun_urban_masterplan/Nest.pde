class Nest {

  // initialise parameters
  Agent ac1 ; // Declare agent 
  Walls[][] vgrid ; // Declare vertical walls 
  Walls[][] hgrid ; // Declare horizontal walls
  Cells[][] cgrid ; // Declare Cells
  int rs; 
  int nmax; 
  int xtrans, ytrans;
  int bI, bJ; 
  int nshelter, nblocks ; 
  // Number of columns and rows in the grid



  // Constructor
  Nest(int tempRs, int tempNmax, int tempCols, int tempRows, int xplace, int yplace, int breedI, int breedJ) {
    rs = tempRs ; 
    nmax = tempNmax ;   
    randomSeed(rs) ; 
    cols=tempCols ; 
    rows=tempRows ; 
    xtrans = xplace; 
    ytrans= yplace;
    bI = breedI;
    bJ = breedJ;

    // Construct Agent, Walls & Cells 

    hgrid = new Walls[cols][rows+1]; // Construct horizontal wals
    vgrid = new Walls[cols+1][rows]; // Construct vertical walls 
    cgrid = new Cells[cols][rows] ; // Construct cells
    ac1 = new Agent(3,5,20,10,bI,bJ); // Construct agent

    for (int i = 0; i < cols; i ++ ) {
      for (int j = 0; j < rows+1; j ++ ) {
        // Initialize each object
        hgrid[i][j] = new Walls(i,j,true);
      }
    }

    for (int i = 0; i < cols+1; i ++ ) {
      for (int j = 0; j < rows; j ++ ) {
        // Initialize each object
        vgrid[i][j] = new Walls(i,j,false);
      }
    }

    for (int i = 0; i < cols ; i ++ ) {
      for (int j = 0; j < rows ; j ++ ) {
        // Initialize each object
        cgrid[i][j] = new Cells(i,j,bI,bJ);
      }
    } 
  } 

  // do a nest-run: run Agents, Walls & Cells 
  void run() {

    // Agents
    ac1.sense();
    ac1.move();
    ac1.build();

    // Walls only display 

    // Cells 

    nshelter = 0 ; 
    for (int i = 0; i < cols; i ++ ) {     
      for (int j = 0; j < rows ; j ++ ) {
        cgrid[i][j].assess();    
      }
    } 

  } 

  // calculate statistics

    void stats() { 

    nblocks=0;
    nshelter=0; 

    for (int i = 0; i < cols; i ++ ) {     
      for (int j = 0; j < rows+1; j ++ ) {
        if (hgrid[i][j].built==true) {
          nblocks++; 
        }
      }
    }

    for (int i = 0; i < cols+1 ; i ++ ) {     
      for (int j = 0; j < rows; j ++ ) {

        if (vgrid[i][j].built==true) {
          nblocks++; 
        }    
      }
    }

    for (int i = 0; i < cols; i ++ ) {     
      for (int j = 0; j < rows ; j ++ ) {
        if (cgrid[i][j].shelter==true) { 
          nshelter++ ; 
        } 
      }
    } 
  }

  // display

  void display() { 
    smooth(); 
    pushMatrix(); 
    translate(xtrans,ytrans);
    
    pushMatrix();
    scale(400.0/577);
    PImage b;
    b = loadImage("site.jpg");
    image(b, 0, 0);
    popMatrix();
    //Agent

    ac1.display(); 

    // Walls 
    for (int i = 0; i < cols; i ++ ) {     
      for (int j = 0; j < rows+1; j ++ ) {
        hgrid[i][j].display();
      }
    }

    for (int i = 0; i < cols+1 ; i ++ ) {     
      for (int j = 0; j < rows; j ++ ) {
        vgrid[i][j].display();
      }
    }


    // Cells

    for (int i = 0; i < cols; i ++ ) {     
      for (int j = 0; j < rows ; j ++ ) {
        cgrid[i][j].display();
      }
    } 


    // Update information 



    fill(200,60);
    noStroke();
    rect(gridEnd+1,0,100,201); 
    fill(0);
    text("Building blocks", gridEnd+2, 20);  
    text("No. sheltered", gridEnd+10 ,80);  
    text("Ratio", gridEnd+40, 140);

    fill(0);
    text(nblocks,gridEnd+50,40) ; // Number of blocks
    text(nshelter,gridEnd+50,100); // Number of cells sheltered
    if(nblocks>0) { 
      text(nshelter/float(nblocks),gridEnd+50,160); 
    } // Ratio of sheltered cells / no of building blocks

   /* if(nblocks==nmax) { 
      save("agent2_5jun_shelter_seed"+rs+"max"+nmax+"extraN.jpg");
      /*for (int ss = 0; ss < ac1.histBuildArray.length; ss ++) { 
       print(ac1.histBuildArray[ss]+",") ;
       }
    }*/
    popMatrix();  
  } 
}










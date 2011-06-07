class Nest {

  // initialise parameters
  Agent ac1 ; // Declare agent 
  Agent ac2;
  Agent ac3;
  Walls[][] vgrid ; // Declare vertical walls 
  Walls[][] hgrid ; // Declare horizontal walls
  Cells[][] cgrid ; // Declare Cells
  int rs; 
  int nmax; 
  int nmaxgen=101;
  int xtrans, ytrans;
  int bI, genN; 
  int nshelter, nblocks ; 
  float tExt=10;
  float tIn=21;
  float pAgent=40;
  float laytot, exttot ;
  float co2_agent=0.25;
  float co2_laytot, co2_exttot;
  float co2_ext=0.04;  
  float co2_int=0.04001;
  // Number of columns and rows in the grid



  // Constructor
  Nest(int tempRs, int tempNmax, int tempCols, int tempRows, int xplace, int yplace, int breedI,int generN) {
    rs = tempRs ; 
    nmax = tempNmax ;   
    randomSeed(rs+32) ; 
    cols=tempCols ; 
    rows=tempRows ; 
    xtrans = xplace; 
    ytrans= yplace;
    bI = breedI;
    genN = generN; 

    // Construct Agent, Walls & Cells 

    hgrid = new Walls[cols][rows+1]; // Construct horizontal wals
    vgrid = new Walls[cols+1][rows]; // Construct vertical walls 
    cgrid = new Cells[cols][rows] ; // Construct cells
    ac1 = new Agent(2,5,20,10,bI,genN); // Construct agent
    ac2 = new Agent(9,2,20,20,bI,genN); // Construct agent
    ac3 = new Agent(17,2,20,15,bI,genN);

    for (int i = 0; i < cols; i ++ ) {
      for (int j = 0; j < rows+1; j ++ ) {
        // Initialize each object
        hgrid[i][j] = new Walls(i,j,true,bI,genN);
      }
    }

    for (int i = 0; i < cols+1; i ++ ) {
      for (int j = 0; j < rows; j ++ ) {
        // Initialize each object
        vgrid[i][j] = new Walls(i,j,false,bI,genN);
      }
    }

    for (int i = 0; i < cols ; i ++ ) {
      for (int j = 0; j < rows ; j ++ ) {
        // Initialize each object
        cgrid[i][j] = new Cells(i,j,bI,genN);
      }
    } 

    // make building shell manually

    hgrid[1][1].construct(1) ; // NORTH WALL
    hgrid[2][1].construct(1) ; // NORTH WALL
    hgrid[3][1].construct(1) ; // NORTH WALL    
    vgrid[4][1].construct(1) ; // EAST WALL   
    vgrid[4][2].construct(1) ; // EAST WALL   
    vgrid[4][3].construct(1) ; // EAST WALL

    hgrid[1][4].construct(1) ; // SOUTH WALL
    hgrid[2][4].construct(1) ; // SOUTH WALL
    hgrid[3][4].construct(1) ; // SOUTH WALL
    vgrid[1][1].construct(1) ; // WEST WALL 
    vgrid[1][2].construct(1) ; // WEST WALL   
    vgrid[1][3].construct(1) ; // WEST WALL
    vgrid[1][4].construct(1) ; // WEST WALL EXTENSION`
    vgrid[1][5].construct(1) ; // WEST WALL EXTENSION`
    vgrid[1][6].construct(1) ; // WEST WALL EXTENSION`
    
    vgrid[4][5].construct(1) ; // WEST WALL EXTENSION`
    vgrid[4][6].construct(1) ; // WEST WALL EXTENSION`
    hgrid[1][7].construct(1) ; // SOUTH WALL
    hgrid[2][7].construct(1) ; // SOUTH WALL
    hgrid[3][7].construct(1) ; // SOUTH WALL
    hgrid[3][5].construct(1) ; // SOUTH WALL
    
    // Start of A 
    vgrid[6][1].construct(1) ; // WEST WALL 
    vgrid[6][2].construct(1) ; // WEST WALL   
    vgrid[6][3].construct(1) ; // WEST WALL
    vgrid[6][4].construct(1) ; // WEST WALL EXTENSION`
    vgrid[6][5].construct(1) ; // WEST WALL EXTENSION`
    vgrid[6][6].construct(1) ; // WEST WALL EXTENSION`
    
    vgrid[9][1].construct(1) ; // WEST WALL 
    vgrid[9][2].construct(1) ; // WEST WALL   
    vgrid[9][3].construct(1) ; // WEST WALpkcpL
    vgrid[7][4].construct(1) ; // WEST WALL EXTENSION`
    vgrid[8][5].construct(1) ; // WEST WALL EXTENSION`
    vgrid[9][6].construct(1) ; // WEST WALL EXTENSION`
    
    hgrid[6][4].construct(1) ; // SOUTH WALL
    hgrid[7][4].construct(1) ; // SOUTH WALL
    hgrid[8][4].construct(1) ; // SOUTH WALL
    
        
    hgrid[7][5].construct(1) ; // SOUTH WALL
    hgrid[8][6].construct(1) ; // SOUTH WALL
    
    hgrid[6][1].construct(1) ; // SOUTH WALL
    hgrid[7][1].construct(1) ; // SOUTH WALL
    hgrid[8][1].construct(1) ; // SOUTH WALL
    // start of L
    vgrid[11][1].construct(1) ; // WEST WALL 
    vgrid[11][2].construct(1) ; // WEST WALL   
    vgrid[11][3].construct(1) ; // WEST WALL
    vgrid[11][4].construct(1) ; // WEST WALL EXTENSION`
    vgrid[11][5].construct(1) ; // WEST WALL EXTENSION`
    vgrid[11][6].construct(1) ; // WEST WALL EXTENSION
    
    hgrid[11][7].construct(1) ; // SOUTH WALL
    hgrid[12][7].construct(1) ; // SOUTH WALL
    hgrid[13][7].construct(1) ; // SOUTH WALL
    hgrid[11][1].construct(1) ; // SOUTH WALL
    hgrid[12][1].construct(1) ; // SOUTH WALL
    hgrid[13][1].construct(1) ; // SOUTH WALL
    vgrid[14][1].construct(1) ; // WEST WALL 
    vgrid[14][2].construct(1) ; // WEST WALL   
    vgrid[14][3].construct(1) ; // WEST WALL
    vgrid[14][4].construct(1) ; // WEST WALL EXTENSION`
    vgrid[14][5].construct(1) ; // WEST WALL EXTENSION`
    vgrid[14][6].construct(1) ; // WEST WALL EXTENSION
    
     // Start of W  
    vgrid[16][1].construct(1) ; // WEST WALL 
    vgrid[16][2].construct(1) ; // WEST WALL   
    vgrid[16][3].construct(1) ; // WEST WALL
    vgrid[16][4].construct(1) ; // WEST WALL EXTENSION`
    vgrid[16][5].construct(1) ; // WEST WALL EXTENSION`
    vgrid[16][6].construct(1) ; // WEST WALL EXTENSION
    
    hgrid[16][7].construct(1) ; // SOUTH WALL
    hgrid[17][7].construct(1) ; // SOUTH WALL
    hgrid[18][5].construct(1) ; // SOUTH WALL
    hgrid[19][7].construct(1) ; // SOUTH WALL
    hgrid[20][7].construct(1) ; // SOUTH WALL
    vgrid[19][6].construct(1) ; // SOUTH WALL
    vgrid[18][6].construct(1) ; // SOUTH WALL
    vgrid[19][5].construct(1) ; // SOUTH WALL
    vgrid[18][5].construct(1) ; // SOUTH WALL
    vgrid[21][1].construct(1) ; // WEST WALL 
    vgrid[21][2].construct(1) ; // WEST WALL   
    vgrid[21][3].construct(1) ; // WEST WALL
    vgrid[21][4].construct(1) ; // WEST WALL EXTENSION`
    vgrid[21][5].construct(1) ; // WEST WALL EXTENSION`
    vgrid[21][6].construct(1) ; // WEST WALL EXTENSION
    
    

    cgrid[1][1].shelter=true;    
    cgrid[1][2].shelter=true;
    cgrid[1][3].shelter=true;
    cgrid[2][1].shelter=true;    
    cgrid[2][2].shelter=true;
    cgrid[2][3].shelter=true;    
    cgrid[3][1].shelter=true;    
    cgrid[3][2].shelter=true;
    cgrid[3][3].shelter=true;    
    
    // A
    
    cgrid[8][1].shelter=true;    
    cgrid[8][2].shelter=true;
    cgrid[8][3].shelter=true;
    cgrid[6][1].shelter=true;    
    cgrid[6][2].shelter=true;
    cgrid[6][3].shelter=true;    
    cgrid[7][1].shelter=true;    
    cgrid[7][2].shelter=true;
    cgrid[7][3].shelter=true;   
  } 

  // do a nest-run: run Agents, Walls & Cells 
  void run() {

    // Agents
    ac1.sense();
    ac1.move();
    ac1.build();
    ac2.sense();
    ac2.move();
    ac2.build();
    ac3.sense();
    ac3.move();
    ac3.build();    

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
    laytot=0;
    exttot=0;
    co2_laytot=0;
    co2_exttot=0;
    for (int i = 0; i < cols; i ++ ) {     
      for (int j = 0; j < rows+1; j ++ ) {
        if (hgrid[i][j].built==true) {
          hgrid[i][j].transfer();
          nblocks+=hgrid[i][j].layers; 
          laytot+=hgrid[i][j].laycount; 
          exttot+=hgrid[i][j].extcount;
          
          co2_laytot+=hgrid[i][j].co2_laycount;
          co2_exttot+=hgrid[i][j].co2count;
        }
      }
    }

    for (int i = 0; i < cols+1 ; i ++ ) {     
      for (int j = 0; j < rows; j ++ ) {

        if (vgrid[i][j].built==true) {
          vgrid[i][j].transfer();
          nblocks+=vgrid[i][j].layers; 
          laytot+=vgrid[i][j].laycount; 
          exttot+=vgrid[i][j].extcount;      
      
          co2_laytot+=hgrid[i][j].co2_laycount;
          co2_exttot+=hgrid[i][j].co2count;    
        }    
      }
    }

    tIn=(exttot+pAgent)/(laytot); // Calculate indoor temperature
    co2_int=co2_ext+co2_agent/9/(co2_laytot);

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

    // Plot 'environment square' first
//    noFill(); 
//    strokeWeight(2);
//    stroke(170,170,255);
//    rect(0,0,cols*gridSize,rows*gridSize);
//    strokeWeight(1);
    //Agent

    
    
    for (int i = 0; i < cols ; i ++ ) {     
      for (int j = 0; j < rows; j ++ ) {
        cgrid[i][j].display();
      }
    }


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
    
      //line(60,0,60,20);
      //line(60,80,60,100);
    ac1.display(); 
    ac2.display();
    ac3.display();
    // Update information 



//    fill(200,60);
//    noStroke();
//    rect(gridEnd+1,0,100,gridEnd); 
//    fill(0);
//    text("CO_2 [%]", gridEnd+20, 20);  
//    //text("T_exterior", gridEnd+10 ,80);  
//    text("T_interior", gridEnd+20, 60);
//
//    fill(0);
//    text(co2_int,gridEnd+50,40) ; // Number of blocks
//    text(tIn,gridEnd+50,80); // Number of cells sheltered
    //if(nblocks>0) { 
    //text(tExt,gridEnd+50,160); 
    //} // Ratio of sheltered cells / no of building blocks

    /* if(nblocks==nmax) { 
     save("agent2_5jun_shelter_seed"+rs+"max"+nmax+"extraN.jpg");
    /*for (int ss = 0; ss < ac1.histBuildArray.length; ss ++) { 
     print(ac1.histBuildArray[ss]+",") ;
     }
     }*/
    popMatrix();  
  } 
}











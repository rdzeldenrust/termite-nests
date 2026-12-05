int gmax= 20; 

Generation[] gen = new Generation[gmax]; 

int gridSize=20;
int cols = 22; 
int rows = 8 ;
int gridEnd, plotEnd;
int inum=100; 
int plotNum=4;
float nWeightIn, eWeightIn, sWeightIn, wWeightIn; 


void setup() {
  gridEnd= cols*gridSize;
  plotEnd=gridEnd; 
  size(400,400);
  //size((plotEnd+20)*min(inum,2)-30,min(ceil(inum/2.0),ceil(plotNum/2))*(rows*gridSize+20)-30);  
  smooth();
  //frameRate(4);
  noStroke();

  for(int gnum = 0 ; gnum<gmax ; gnum ++ ) {
    gen[gnum] = new Generation(1,1,1,1,gnum); 
  }

}

void draw() {
  background(255);  
 
  
  for(int gnum = 0 ; gnum< gmax ; gnum ++ ) {
    if(gen[gnum].genExit==0) { // if present generation has not finished 
      if((gen[gnum].gstatus==1) || (gnum==0)) { // if the previous generation is done 
          
        gen[gnum].weigh();
        gen[gnum].run() ;
      }
    }
  }
}

// Pause and continue controls

void keyPressed() {
  if(key == 'p') {
    noLoop(); 
  }
  if(key == 'c') {
    loop();
  }
  if(key == 'n') {
    redraw();
  }
  
    if(key == 'f') {save("urban"+nf(day(),0)+"d"+nf(hour(),0)+"hr"+nf(second(),0)+".png");} 
}













class Agent {
  int x,y, step, mS,r ;
  float rb; 
  int mStep; 
  int nstep=0;
  int imin,imax,jmin,jmax;
  int i,j;
  int moveDir, buildDir, nbuild;
  int stepLength;
  int[] moveArray = new int[0];  
  int[] buildArray = new int[0];
  String[] histBuildArray = new String[0];  
  int xleft, xright, ytop, ybottom; 
  int bI, genN; 
  float nWeight, eWeight, sWeight, wWeight, nMax, eMax, sMax, wMax;
  boolean testshelt= false;
  boolean phersens=true;
  int t_target=30;
  int blayers;
  float heatlosstemp, heatlosstempprev;
  int block, co2_fb;
  float co2_thresh=2; 

  // Make constructor
  Agent(int ipos, int jpos, int stepSize, int stepMaximum, int breedI, int generN) {
    x = ipos*gridSize+gridSize/2;
    y = jpos*gridSize+gridSize/2;
    step = stepSize; 
    mStep = int(random(0,stepMaximum));
    bI = breedI;
    genN = generN; 
  }

  void sense() {

    // What direction is available to move/build?
    // detect surroundings (should be global though) 
    i=(x-gridSize/2)/gridSize;
    j=(y-gridSize/2)/gridSize;
    xleft=x-gridSize/2;
    xright=x+gridSize/2;
    ytop=y-gridSize/2;
    ybottom=y+gridSize/2;


    // What is already built?
    buildArray = new int[0];
    nWeight=0;
    eWeight=0;
    sWeight=0;
    wWeight=0;
    
    nbuild=0;
    
    if(genN==0) { // for first generation, no sensing
      gen[genN].breed[bI].hgrid[i][j].heatloss=1 ;  // North
      gen[genN].breed[bI].vgrid[i+1][j].heatloss=1 ;  // East   
      gen[genN].breed[bI].hgrid[i][j+1].heatloss=1 ;  // South
      gen[genN].breed[bI].vgrid[i][j].heatloss=1 ;  // West
    } 

    if(genN==0) {
      block=1;
    }
    
    // Also sense heatloss
    if (gen[genN].breed[bI].hgrid[i][j].built==true) {  
      nWeight = gen[genN].eWeightIn*gen[genN].breed[bI].hgrid[i][j].heatloss; // North
      nbuild+=1;
    }  

    if (gen[genN].breed[bI].vgrid[i+1][j].built==true) { 
      eWeight = gen[genN].eWeightIn*gen[genN].breed[bI].vgrid[i+1][j].heatloss; // East
      nbuild+=1;
    }

    if (gen[genN].breed[bI].hgrid[i][j+1].built==true) { 
      sWeight = gen[genN].eWeightIn*gen[genN].breed[bI].hgrid[i][j+1].heatloss ; // South
      nbuild+=1;
    }

    if (gen[genN].breed[bI].vgrid[i][j].built==true) { 
      wWeight = gen[genN].eWeightIn*gen[genN].breed[bI].vgrid[i][j].heatloss ; // West
      nbuild+=1;
    }
    nbuild=1;


    nMax=nWeight;
    eMax=eWeight+nMax;
    sMax=sWeight+eMax;
    wMax=wWeight+sMax;


    if (gen[genN].breed[bI].cgrid[i][j].shelter==true) {
      testshelt=true; 
    }

    // Where can we move?
    moveArray = new int[0];
    if ((j>0) && (gen[genN].breed[bI].hgrid[i][j].built==false ) ) { 
      moveArray = append(moveArray,0) ; 
    } // North
    if ((i>0) && (gen[genN].breed[bI].vgrid[i][j].built==false)) { 
      moveArray = append(moveArray,3) ; 
    } // West
    if ((i<cols-1) && (gen[genN].breed[bI].vgrid[i+1][j].built==false) ){ 
      moveArray = append(moveArray,1) ; 
    } // East
    if ((j<rows-1) && (gen[genN].breed[bI].hgrid[i][j+1].built==false)){ 
      moveArray = append(moveArray,2) ; 
    } // South

    // PHEROMONE SENSING
    if(phersens==false) {
      if(gen[genN].breed[bI].cgrid[i][j].cpher==1) { 
        nstep=mStep-2; 
      }// if pheromone level = 1, build in two steps
      if(gen[genN].breed[bI].cgrid[i][j].cpher==2) { 
        nstep=mStep-1; 
      }// if pheromone level = 2, build in one step     
      if(gen[genN].breed[bI].cgrid[i][j].cpher>2) { 
        nstep=mStep-0; 
      }// if pheromone level = 1, build this step 
      if(gen[genN].breed[bI].cgrid[i][j].cpher>0) { 
        phersens=true ; 
      }// if pheromone level = 1, build this step 
    }
    //bug(x,y,220); //display bug at beginning of timestep

    // sense local heat loss

  }



  void move() {
    if(nstep<mStep){ 

      // Move the bug a step in a random direction 
      if(moveArray.length >0) { // if there is more than one option
        r = int(random(0,moveArray.length)); // take random value of moveArray
        moveDir = moveArray[r];//int(random(0,4)) select moveArray value
        stepLength= 1;//int(random(1,3));

        if (moveDir == 0) { 
          y -= step*stepLength ;  
        }
        if (moveDir == 1) { 
          x += step*stepLength ;  
        }
        if (moveDir == 2) { 
          y += step*stepLength ;  
        }
        if (moveDir == 3) { 
          x -= step*stepLength ;  
        }
      }
      nstep++; 

    }
  }

  void build(){
    if(nstep==mStep) {
      sense();
      if(gen[genN].breed[bI].tIn<t_target) {
        if(wMax>0) { // if there is more than one option
          rb=random(0,wMax);
          blayers=1;
          if(rb<=nMax) {
            buildDir = 0 ; // build north
            heatlosstemp=gen[genN].breed[bI].hgrid[i][j].heatloss ;  
            if(heatlosstemp>=heatlosstempprev) { blayers=2; } else { blayers=block; } 
            if((heatlosstemp<heatlosstempprev) && (gen[genN].breed[bI].co2_int>2)) { blayers=2; }
            if((heatlosstemp>=heatlosstempprev) && (gen[genN].breed[bI].co2_int>2)) { blayers=block; }      
            gen[genN].breed[bI].hgrid[i][j].construct(blayers*nbuild) ; 
          }

          if((rb>nMax) && (rb<=eMax)) {
            buildDir = 1 ; // build east
            heatlosstemp=gen[genN].breed[bI].vgrid[i+1][j].heatloss ;  
            if(heatlosstemp>=heatlosstempprev) { blayers=2; } else { blayers=block; } 
            if((heatlosstemp<heatlosstempprev) && (gen[genN].breed[bI].co2_int>2)) { blayers=2; }
            if((heatlosstemp>=heatlosstempprev) && (gen[genN].breed[bI].co2_int>2)) { blayers=block; }            
            gen[genN].breed[bI].vgrid[i+1][j].construct(blayers*nbuild) ; 
          }

          if((rb>eMax) && (rb<=sMax)) {
            buildDir = 2 ; // build south
            heatlosstemp=gen[genN].breed[bI].hgrid[i][j+1].heatloss ;  
            if(heatlosstemp>=heatlosstempprev) { blayers=2; } else { blayers=block; }
            if((heatlosstemp<heatlosstempprev) && (gen[genN].breed[bI].co2_int>2)) { blayers=2; }
            if((heatlosstemp>=heatlosstempprev) && (gen[genN].breed[bI].co2_int>2)) { blayers=block; }      
            gen[genN].breed[bI].hgrid[i][j+1].construct(blayers*nbuild) ;           
          }

          if((rb>sMax) && (rb<=wMax)) {
            buildDir = 3 ; // build west
            heatlosstemp=gen[genN].breed[bI].vgrid[i][j].heatloss ;  
            if(heatlosstemp>=heatlosstempprev) { blayers=2; } else { blayers=block; }  
            if((heatlosstemp<heatlosstempprev) && (gen[genN].breed[bI].co2_int>2)) { blayers=2; }
            if((heatlosstemp>=heatlosstempprev) && (gen[genN].breed[bI].co2_int>2)) { blayers=block; }      
            gen[genN].breed[bI].vgrid[i][j].construct(blayers*nbuild) ;           
          }
          heatlosstempprev=heatlosstemp;
         // if(gen[genN].breed[bI].co2_int>2 ) { heatlosstempprev=-1*heatlosstempprev; }
          //if(genN==0) { heatlosstempprev = 1000000 ; }
          
          phersens=true;
          // x=10;
          //y=10;
          histBuildArray = append(histBuildArray,nf(buildDir,1));
        }
        //delay(100);
      }
      nstep=0;
    }
  } 

  void display() { 
    bug(x,y); 
  }


  // construction of bug shape below
  void bug(float x, float y) {

    fill(0);  
    stroke(0);
    ellipse(x,y,10,16);
    strokeWeight(1);
    noFill();
    beginShape();
    vertex(x-9,y-10);
    vertex(x-7,y-2);
    vertex(x+7,y-2);
    vertex(x+9,y-10);
    endShape();

    beginShape();
    vertex(x-9,y+10);
    vertex(x-7,y+2);
    vertex(x+7,y+2);
    vertex(x+9,y+10);
    endShape();
  }

}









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

    if(tcell>31) {
      fill(255,255-(tcell-10)*10,255-(tcell-11)*10);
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


class Generation {

  // initialise parameters
  int inum=100;
  Nest[] breed = new Nest[inum]; // initialise Nests

  int nmax=500; 
  int nmaxgen=501 ; // maximum number of blocks before new generation
  int xplace, yplace; 
  int plotNum = 6 ; 
  String[] sheltArray = new String[inum];  
  int finNum; 
  int gstatus=0;
  int genN ; 
  int genExit=0;
  int sheltCalc ;
  boolean weighStart = true ;   
  float rw,wdir; 
  float nWeightIn, eWeightIn, sWeightIn, wWeightIn; 
  float csize=1;



  // Constructor
  Generation(float nWei, float eWei, float sWei, float wWei,int generN) {
    nWeightIn = nWei ; 
    eWeightIn = eWei ; 
    sWeightIn = sWei ; 
    wWeightIn = wWei ;
    genN = generN ; 


    // Construct Agent, Walls & Cells 

    for(int ii = 0; ii < inum ; ii++) {
      yplace=floor(ii/2.0)*(rows*gridSize+10) ;
      xplace = 0 + (10+plotEnd) * (ii%2) ; 
      breed[ii] = new Nest(ii,nmax,cols,rows,xplace,yplace,ii,genN) ; // initalise nest with randomSeed & maximum number of walls
    }

  }

  void weigh() {
    if(weighStart==true) { //only 
      rw=1; // look at EAST WALL ONLYint(random(0,3));
      wdir=1;//2 * (0.5 - int(random(0,1)));

      if(genN>0) { // apart from the first generation, assess the improvement over the previous performance
        if(genN>1) {
          if(gen[genN-2].sheltCalc <= gen[genN-1].sheltCalc) {
            //println(genN+" is an improvement on "+(genN-1));
            rw=gen[genN-1].rw ;
            wdir=gen[genN-1].wdir*-1 ;
            csize=gen[genN-1].csize/2;
            println(rw);
            println(wdir);
          } 
          else {
            wdir=gen[genN-1].wdir;
            csize=gen[genN-1].csize;
          }
        }

        if(rw==0) { 
          gen[genN].nWeightIn = gen[genN-1].nWeightIn + wdir * 0.5 ; 
        } 
        if(rw==1) { 
          gen[genN].eWeightIn = gen[genN-1].eWeightIn + wdir * 0.1*csize ; 
        }    
        if(rw==2) { 
          gen[genN].sWeightIn = gen[genN-1].sWeightIn + wdir * 0.5 ; 
        }            
        if(rw==3) { 
          gen[genN].wWeightIn = gen[genN-1].wWeightIn + wdir * 0.5 ; 
        }        
      }    


      weighStart = false ;
    }
  }


  // do a nest-run: run Agents, Walls & Cells 
  void run() {

    finNum=inum;

    for(int ii = 0; ii < inum ; ii++) {
      if(gen[genN].breed[ii].tIn<breed[ii].ac1.t_target) { 
        gen[genN].breed[ii].run() ;
        gen[genN].breed[ii].stats() ; 
      }

      if(ii<plotNum) { 
        gen[genN].breed[ii].display() ; 
      } // only display 9 nests on screen

      if(gen[genN].breed[ii].tIn>=breed[ii].ac1.t_target) { 
        gen[genN].sheltArray[ii]=nf(gen[genN].breed[ii].nblocks,2); 

        finNum--; 
        //saveStrings("breed"+ii+"histBuildArray.txt", breed[ii].ac1.histBuildArray) ; 
      }

      if(finNum==0) {

        gen[genN].sheltCalc = gen[genN].sheltCalc + gen[genN].breed[ii].nblocks ; 

        if(genN<gmax-1) {
          gen[genN+1].gstatus=1;
        }
        //noLoop();
        genExit=1; 

        sheltArray = append(sheltArray,nf(nWeightIn,2,1)); 
        sheltArray = append(sheltArray,nf(eWeightIn,2,1)); 
        sheltArray = append(sheltArray,nf(sWeightIn,2,1)); 
        sheltArray = append(sheltArray,nf(wWeightIn,2,1));         

        saveStrings("sheltArray"+inum+"G"+genN+".txt",gen[genN].sheltArray) ;  
        background(255); 
        println("Generation "+genN+" done");  
        println(gen[genN].sheltCalc);
        println("G"+genN+" weights: "+gen[genN].nWeightIn+", "+gen[genN].eWeightIn+", "+gen[genN].sWeightIn+", "+gen[genN].wWeightIn) ;
      }      
    }

  }
}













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
    randomSeed(rs) ; 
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


    hgrid[1][4].construct(1) ; // SOUTH WALL
    hgrid[2][4].construct(1) ; // SOUTH WALL
    hgrid[3][4].construct(1) ; // SOUTH WALL
    
    vgrid[1][1].construct(1) ; // WEST WALL 
    vgrid[1][2].construct(1) ; // WEST WALL   
    vgrid[1][3].construct(1) ; // WEST WALL
    vgrid[1][4].construct(1) ; // WEST WALL EXTENSION`
    vgrid[1][5].construct(1) ; // WEST WALL EXTENSION`
    vgrid[1][6].construct(1) ; // WEST WALL EXTENSION``
    
    // Start of A 
    vgrid[6][1].construct(1) ; // WEST WALL 
    vgrid[6][2].construct(1) ; // WEST WALL   
    vgrid[6][3].construct(1) ; // WEST WALL
    vgrid[6][4].construct(1) ; // WEST WALL EXTENSION`
    vgrid[6][5].construct(1) ; // WEST WALL EXTENSION`
    vgrid[6][6].construct(1) ; // WEST WALL EXTENSION`
    
    hgrid[6][7].construct(1) ; // SOUTH WALL
    hgrid[7][7].construct(1) ; // SOUTH WALL
    hgrid[8][7].construct(1) ; // SOUTH WALL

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
    
    

    cgrid[11][1].shelter=true;    
    cgrid[11][2].shelter=true;
    cgrid[11][3].shelter=true;
    cgrid[12][1].shelter=true;    
    cgrid[12][2].shelter=true;
    cgrid[12][3].shelter=true;    
    cgrid[13][1].shelter=true;    
    cgrid[13][2].shelter=true;
    cgrid[13][3].shelter=true;    
    
    // A
    
    cgrid[11][4].shelter=true;    
    cgrid[11][5].shelter=true;
    cgrid[11][6].shelter=true;
    cgrid[12][4].shelter=true;    
    cgrid[12][5].shelter=true;
    cgrid[12][6].shelter=true;    
    cgrid[13][4].shelter=true;    
    cgrid[13][5].shelter=true;
    cgrid[13][6].shelter=true; 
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
    if (built==true) {
      stroke(0);
      strokeWeight(layers/uwall);
      stroke(5*layers/uwall) ;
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








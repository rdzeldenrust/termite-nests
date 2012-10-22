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
  int t_target=40;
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
    stroke(0,0,0);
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










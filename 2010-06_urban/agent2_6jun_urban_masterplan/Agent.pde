class Agent {
  int x,y, step, mS, r ;
  int mStep; 
  int nstep=0;
  int imin,imax,jmin,jmax;
  int i,j;
  int moveDir, buildDir;
  int stepLength;
  int[] moveArray = new int[0];  
  int[] buildArray = new int[0];
  int[] histBuildArray = new int[0];  
  int xleft, xright, ytop, ybottom; 
  int bI, bJ ; 
  float gr;
  color cp;


  // Make constructor
  Agent(int ipos, int jpos, int stepSize, int stepMaximum, int breedI, int breedJ) {
    x = ipos*gridSize+gridSize/2;
    y = jpos*gridSize+gridSize/2;
    step = stepSize; 
    mStep = int(random(stepMaximum));
    bI = breedI;
    bJ = breedJ;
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


    // What already is built?
    buildArray = new int[0];

    // Environmental features?
    if(breed[bI][bJ].cgrid[i][j].shelter==false) { 
      for(int t=0; t<10; t++) {  
        if (breed[bI][bJ].vgrid[i][j].built==false) { 
          buildArray = append(buildArray,3) ; 
        } // West
      }
    }

    if (breed[bI][bJ].hgrid[i][j].built==false ) {  
      buildArray = append(buildArray,0) ;  
    } // North

    if (breed[bI][bJ].hgrid[i][j+1].built==false) { 
      buildArray = append(buildArray,2) ; 
    } // East
    if (breed[bI][bJ].vgrid[i+1][j].built==false) { 
      buildArray = append(buildArray,1) ;
    } // South

    // Where can we move?
    moveArray = new int[0];
    if (j>0) { 
      moveArray = append(moveArray,0) ; 
    } // North
    if (i>0) { 
      moveArray = append(moveArray,3) ; 
    } // West
    if (i<cols-1) { 
      moveArray = append(moveArray,1) ; 
    } // East
    if (j<rows-1) { 
      moveArray = append(moveArray,2) ; 
    } // South


    //bug(x,y,220); //display bug at beginning of timestep

  }



  void move() {
    if(nstep<mStep) { 

      // Move the bug a step in a random direction 
      //if(moveArray.length >0) { // if there is more than one option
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

      nstep++; 
    }
  }

  void build(){
    if(nstep==mStep) {
      sense();
      cp=get(x,y);
      gr=(red(cp)+blue(cp)+green(cp))/3.0;

      if(gr>250.0) {
        if(buildArray.length >1) { // if there is more than one option
          r = int(random(0,buildArray.length)); // take random value of buildArray
          buildDir = buildArray[r]; // select buildArray value
          histBuildArray = append(histBuildArray,buildDir);
          if(buildDir==0) { // North 
            breed[bI][bJ].hgrid[i][j].construct() ; 
          }

          if(buildDir==1) { // East
            breed[bI][bJ].vgrid[i+1][j].construct() ; 
          }

          if(buildDir==2) { // South
            breed[bI][bJ].hgrid[i][j+1].construct() ; 
          }

          if(buildDir==3) { // West
            breed[bI][bJ].vgrid[i][j].construct() ; 
          }

          //delay(100);
        }
      }
        nstep=0;
    }
  } 

  void display() { 
    bug(x,y,0); 
  }


  // construction of bug shape below
  void bug(float x, float y, int c) {
    pushMatrix(); 
    translate(x,y);
    scale(0.5);
    fill(c);  
    stroke(c);
    ellipse(0,0,10,16);
    strokeWeight(1);
    noFill();
    beginShape();
    vertex(0-9,0-10);
    vertex(0-7,0-2);
    vertex(0+7,0-2);
    vertex(0+9,0-10);
    endShape();

    beginShape();
    vertex(0-9,0+10);
    vertex(0-7,0+2);
    vertex(0+7,0+2);
    vertex(0+9,0+10);
    endShape();
    popMatrix();
  }

}




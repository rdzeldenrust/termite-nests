class Generation {

  // initialise parameters
  int inum=6;
  Nest[] breed = new Nest[inum]; // initialise Nests

  int nmax=15; 
  int nmaxgen=31 ; // maximum number of blocks before new generation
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



  // Constructor
  Generation(float nWei, float eWei, float sWei, float wWei,int generN) {
    nWeightIn = nWei ; 
    eWeightIn = eWei ; 
    sWeightIn = sWei ; 
    wWeightIn = wWei ;
    genN = generN ; 


    // Construct Agent, Walls & Cells 

    for(int ii = 0; ii < inum ; ii++) {
      yplace=floor(ii/3.0)*(rows*gridSize+10) ;
      xplace = 0 + (10+plotEnd) * (ii%3) ; 
      breed[ii] = new Nest(ii,nmax,cols,rows,xplace,yplace,ii,genN) ; // initalise nest with randomSeed & maximum number of walls
    }

  }
 
  void weigh() {
    if(weighStart==true) { //only 
          rw=int(random(0,3));
          wdir=2 * (0.5 - int(random(0,1)));

          if(genN>1) { // apart from the first generation, assess the improvement over the previous performance
            if(gen[genN-2].sheltCalc <= gen[genN-1].sheltCalc) {
              //println(genN+" is an improvement on "+(genN-1));
              rw=gen[genN-1].rw ;
              wdir=gen[genN-1].wdir ; 
              println(rw);
              println(wdir);
            }
 
          if(rw==0) { 
            gen[genN].nWeightIn = gen[genN-1].nWeightIn + wdir * 0.5 ; 
          } 
          if(rw==1) { 
            gen[genN].eWeightIn = gen[genN-1].eWeightIn + wdir * 0.5 ; 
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
      if(gen[genN].breed[ii].nblocks < breed[ii].nmax) { 
        gen[genN].breed[ii].run() ;
        gen[genN].breed[ii].stats() ; 
      }

      if(ii<plotNum) { 
        gen[genN].breed[ii].display() ; 
      } // only display 9 nests on screen

      if(gen[genN].breed[ii].nblocks==breed[ii].nmaxgen) { 
        gen[genN].sheltArray[ii]=nf(gen[genN].breed[ii].nshelter,2); 

        finNum--; 
        //saveStrings("breed"+ii+"histBuildArray.txt", breed[ii].ac1.histBuildArray) ; 
      }

      if(finNum==0) {
        
        gen[genN].sheltCalc = gen[genN].sheltCalc + gen[genN].breed[ii].nshelter ; 
        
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













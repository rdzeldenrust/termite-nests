class Generation {

  // initialise parameters
  Nest[] breed = new Nest[inum]; // initialise Nests
  int inum=100;
  int nmax=30; 
  int xplace, yplace; 
  int plotNum = 6 ; 
  String[] sheltArray = new String[inum];  
  int finNum; 


  // Constructor
  Generation(int tempRs) {
    rs = tempRs ; 


    // Construct Agent, Walls & Cells 

      for(int ii = 0; ii < inum ; ii++) {
      yplace=floor(ii/3.0)*(rows*gridSize+20) ;
      xplace = -20 + (20+plotEnd) * (ii%3) ; 
      breed[ii] = new Nest(ii,nmax,cols,rows,xplace,yplace,ii) ; // initalise nest with randomSeed & maximum number of walls
    }

  }


  // do a nest-run: run Agents, Walls & Cells 
  void run() {

    finNum=inum;
    for(int ii = 0; ii < inum ; ii++) {
      if(breed[ii].nblocks < breed[ii].nmax) { 
        breed[ii].run() ;
        breed[ii].stats() ; 
      }

      if(ii<plotNum) { 
        breed[ii].display() ; 
      } // only display 9 nests on screen

      if(breed[ii].nblocks==breed[ii].nmax) { 
        sheltArray[ii]=nf(breed[ii].nshelter,2); 
        finNum--; 
        //saveStrings("breed"+ii+"histBuildArray.txt", breed[ii].ac1.histBuildArray) ; 
      } 

      if(finNum==0) {
        noLoop();
        saveStrings("sheltArray"+inum+".txt", sheltArray) ;  
        println("Done");   
      }      
    }

  }
}











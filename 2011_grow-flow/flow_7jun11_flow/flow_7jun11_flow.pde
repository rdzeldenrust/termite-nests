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














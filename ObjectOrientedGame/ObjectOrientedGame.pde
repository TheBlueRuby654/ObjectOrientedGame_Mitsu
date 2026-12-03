//Mitsu Platformer
Block[] ground;
Block[][] underGround;
PImage topGround;
PImage bottomGround;
void setup(){
  size(400,400);
  
  topGround = loadImage("BlockTopPlaceholder.png");
  bottomGround = loadImage("underGroundPlaceholder.png");
  
  ground = new Block[10];
  for(int i = 0; i < ground.length; i+= 1){
    ground[i] = new Block(i*40,280,topGround);
  }
  underGround = new Block[2][10];
  for(int i = 0; i < 2; i+= 1){
    for(int j = 0; j < ground.length; j++){
      underGround[i][j] = new Block(j*40,320 + (i*40),bottomGround);
    }
  }
  
}

void draw(){
  for(int i = 0; i < ground.length; i+= 1){
    ground[i].display();
  }  
  for(int i = 0; i < 2; i+= 1){
    for(int j = 0; j < ground.length; j++){
      underGround[i][j].display();
    }
  }
}

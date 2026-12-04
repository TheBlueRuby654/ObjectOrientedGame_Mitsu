//Mitsu Platformer
Block[] ground;
Block[][] underGround;
ArrayList<Block> platforms =  new ArrayList<Block>();
Player mitsu;

PImage topGround;
PImage bottomGround;
PImage platformImg;

boolean isOnScreen1 = true;
boolean isOnScreen2 = false;
boolean isOnScreen3 = false;
boolean isOnScreen4 = false;
boolean isOnBossScreen = false;

void setup(){
  size(400,400);
  //loading the grass and the dirt images
  topGround = loadImage("BlockTopPlaceholder.png");
  bottomGround = loadImage("underGroundPlaceholder.png");
  
  //making the top of the ground
  ground = new Block[10];
  for(int i = 0; i < ground.length; i+= 1){
    ground[i] = new Block(i*40,280,topGround);
  }
  //making the dirt areas
  underGround = new Block[2][10];
  for(int i = 0; i < 2; i+= 1){
    for(int j = 0; j < ground.length; j++){
      underGround[i][j] = new Block(j*40,320 + (i*40),bottomGround);
    }
  }
  mitsu = new Player();
}


void draw(){
 //displaying the ground
background(210);
imageMode(CORNER);

if(!isOnScreen4){
  for(int i = 0; i < 10; i+= 1){
    ground[i].display();
  }

  for(int i = 0; i < 2; i+= 1){
    for(int j = 0; j < 10; j++){
      underGround[i][j].display();
    }
  }
}
  //displaying and moving the player
  mitsu.display();
  moveCheck();
  mitsu.jump();
  mitsu.move();
  collision();
  nextScreen();
}


void moveCheck(){
  /*
    Checks if the player has moved on the x axis and sets their velocity acordingly.
  */
  if(keyPressed){
    if(key == 'd' || key == 'D'){
      mitsu.playerVelocity.x = 2;
      mitsu.isPlayerWalking = true;
    }else
    if(key == 'a' || key == 'A'){
      mitsu.playerVelocity.x = -2;
      mitsu.isPlayerWalking = true;
    }
  }

}

void keyReleased(){
  //handles player velocity upon letting go of a key on the x-axis
  if(key == 'a' || key == 'A' || key == 'd' || key == 'D'){
    mitsu.playerVelocity.x = 0;
    mitsu.isPlayerWalking = false;
  }
}

void collision(){
  /*
    handles the player not phasing through the ground after jumping.
  */
  for(int i = 0; i < ground.length; i++){
    if((ground[i].blockPos.y <= mitsu.playerPos.y + mitsu.playerSize.y) && ((mitsu.playerPos.x + mitsu.playerSize.x >= ground[i].blockPos.x) && mitsu.playerPos.x <= ground[i].blockPos.x + 40)){
      mitsu.playerVelocity.y = 0;
      mitsu.isPlayerJumping = false;
      mitsu.playerPos.y = ground[i].blockPos.y - mitsu.playerSize.y;
    }
  }
  
  }
  
  
void nextScreen(){
  //checks to see if player is leaving current screen
  if(mitsu.playerPos.x >= width){
    //checks what screen the player is currently on and moves to the next
    if(isOnScreen1){
      isOnScreen2 = true;
      isOnScreen1 = false;
      mitsu.playerPos.x = 0;
    }else if(isOnScreen2){
      isOnScreen3 = true;
      isOnScreen2 = false;
      mitsu.playerPos.x = 0;
    }else if(isOnScreen3){
      isOnScreen4 = true;
      isOnScreen3 = false;
      mitsu.playerPos.x = 0;
    }else if(isOnScreen4){
      isOnBossScreen = true;
      isOnScreen4 = false;
      mitsu.playerPos.x = 0;
    }
  
  }


}

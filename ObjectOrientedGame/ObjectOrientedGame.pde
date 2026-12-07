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
boolean onAPlatform = false;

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

  for(int i = 0; i < 10; i+= 1){
    ground[i].display();
  }

  for(int i = 0; i < 2; i+= 1){
    for(int j = 0; j < 10; j++){
      underGround[i][j].display();
    }
  }
  for(int i = 0; i < platforms.size(); i++){
      platforms.get(i).display();
  }

  //displaying and moving the player
  mitsu.display();
  moveCheck();
  mitsu.jump();
  mitsu.move();
  collision();
  nextScreen();
  fallPlease();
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
    Also handles collision between player and platforms
  */
  for(int i = 0; i < ground.length; i++){
    if((ground[i].blockPos.y <= mitsu.playerPos.y + mitsu.playerSize.y) && ((mitsu.playerPos.x + mitsu.playerSize.x >= ground[i].blockPos.x) && mitsu.playerPos.x <= ground[i].blockPos.x + 40)){
      mitsu.playerVelocity.y = 0;
      mitsu.isPlayerJumping = false;
      mitsu.playerPos.y = ground[i].blockPos.y - mitsu.playerSize.y;
    }
  }
  
  
  for(int i = 0; i < platforms.size(); i++){
    //checks players x position with the platforms
    if(mitsu.playerPos.x + 40 > platforms.get(i).blockPos.x + 1 && mitsu.playerPos.x < platforms.get(i).blockPos.x + 40){
        //checks players y position against the blocks
        if(mitsu.playerPos.y + mitsu.playerSize.y >= platforms.get(i).blockPos.y + 1 && mitsu.playerPos.y + mitsu.playerSize.y <= platforms.get(i).blockPos.y + 40){
          if(mitsu.playerPos.x + 40 < platforms.get(i).blockPos.y + 40){
               mitsu.playerPos.x = platforms.get(i).blockPos.x - 40;
          }else{
               mitsu.playerPos.x = platforms.get(i).blockPos.x + 40;
          }

        }
     }
    if((platforms.get(i).blockPos.y <= mitsu.playerPos.y + mitsu.playerSize.y) && ((mitsu.playerPos.x + mitsu.playerSize.x >= platforms.get(i).blockPos.x) && mitsu.playerPos.x <= platforms.get(i).blockPos.x + 40)){
      mitsu.playerVelocity.y = 0;
      mitsu.isPlayerJumping = false;
    //  mitsu.playerPos.y = platforms.get(i).blockPos.y - mitsu.playerSize.y;
    }
  
  }
  
  
  }
  
void fallPlease(){
  for(int j = 0; j < platforms.size(); j++){
    if(mitsu.playerPos.y < platforms.get(j).blockPos.y && !(mitsu.playerPos.x + 40 > platforms.get(j).blockPos.x && mitsu.playerPos.x < platforms.get(j).blockPos.x + 40)){
      //println("here?");
      for(int i = 0; i < ground.length; i++){
        if(mitsu.playerPos.y < ground[i].blockPos.y && !(mitsu.playerPos.x + 40 > ground[i].blockPos.x && mitsu.playerPos.x < ground[i].blockPos.x + 40)){
       //   println(mitsu.playerPos.y < ground[i].blockPos.y);
      //    print(" begin");
      //    println(mitsu.playerPos.y);
     //     println(ground[i].blockPos.y);
        //  println(!(mitsu.playerPos.x + 40 > ground[i].blockPos.x && mitsu.playerPos.x < ground[i].blockPos.x + 40));

          mitsu.move(1);
        
        }
      }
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
      platforms.add(new Block(360,280,bottomGround));
      platforms.add(new Block(360,240,bottomGround));
      platforms.add(new Block(360,200,topGround));
      
      
      platforms.add(new Block(240,280,bottomGround));
      platforms.add(new Block(240,240,topGround));
      
    }else if(isOnScreen2){
      isOnScreen3 = true;
      isOnScreen2 = false;
      mitsu.playerPos.x = 0;
      for(int i = platforms.size() - 1; i >= 0; i--){
        platforms.remove(i);
      }
      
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

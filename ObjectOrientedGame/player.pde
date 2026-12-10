public class Player{
  PVector playerPos;
  PVector playerVelocity;
  PVector playerAcceleration;
  PVector playerSize;
  //the players idle animation
  PImage[] playerIdle;
  int playerIdleCounter = 0;
  //the players moving animation
  PImage[] playerWalking;
  int playerWalkingCounter = 0;
  boolean isPlayerWalking;
  boolean isStandingStill;
  boolean isInAir;
  float playerJumpFrame = 0;
  boolean isPlayerJumping = false;
  int health;
  
  Player(){
    playerPos = new PVector(0,200);
    playerVelocity = new PVector(0,0);
    playerAcceleration = new PVector(0,.1);
    playerSize = new PVector(40,80);
    isStandingStill = true;
    isInAir = false;
    playerIdle = new PImage[4];
    playerIdle[0] = loadImage("Mitsu1Placeholder.png");
    playerIdle[1] = loadImage("Mitsu2Placeholder.png");
    playerIdle[2] = loadImage("Mitsu3Placeholder.png");
    playerIdle[3] = loadImage("Mitsu2Placeholder.png");
    playerWalking = new PImage[5];
    playerWalking[0] = loadImage("mitsu1MovementPlaceholder.png");
    playerWalking[1] = loadImage("mitsu2MovementPlaceholder.png");
    playerWalking[2] = loadImage("mitsu3MovementPlaceholder.png");
    playerWalking[3] = loadImage("mitsu4MovementPlaceholder.png");
    playerWalking[4] = loadImage("mitsu3MovementPlaceholder.png");
    health = 3;
  }
  
  void display(){
    if(isStandingStill || (isInAir && !isPlayerWalking)){
      image(playerIdle[playerIdleCounter],playerPos.x, playerPos.y, playerSize.x, playerSize.y);
    } else if(isPlayerWalking){
      image(playerWalking[playerWalkingCounter],playerPos.x, playerPos.y, playerSize.x, playerSize.y);
    }
    /*checks if the player is moving, and if they are, 
    resets the players idle animation and moves to a walking animation
    */
    if(playerVelocity.x != 0 || playerVelocity.y != 0){
      isStandingStill = false;
      isPlayerWalking = true;
      playerIdleCounter = 0;
    } else{
      isStandingStill = true;
      isInAir = false;
      playerJumpFrame = 0;
      isPlayerJumping = false;
      isPlayerWalking = false;
    }
    //scrolling through the players Idle andimation 
    if(frameCount % 60 == 0 && (isStandingStill)){
      //println(isInAir);
      if(playerIdleCounter == 3){
        playerIdleCounter = 0;
      } else {
        playerIdleCounter++;
      }
    } else if(frameCount % 60 == 0 && isPlayerWalking){
      //println(isInAir);
      if(playerWalkingCounter == 4){
        playerWalkingCounter = 0;
      } else {
        playerWalkingCounter++;
      }
    }
  }
  
  //checks if the player has hit space, and if they are already in air.
  // I could not get the player to be unable to jump mid air if they are falling off of something without jumping first.
  void jump(){
    if(keyPressed){
      if(key == ' ' && isInAir == false){
          isPlayerJumping = true;
         // isInAir = true;
      }
    }
  }
  
  void move(){
    /*
    checks the players x pos to see if they are leaving the wrong way
    fixes them if they are, otherwise allows the player to move left and right.
    */
    if(playerPos.x >= 0){
      playerPos.x += playerVelocity.x;
    } else{
      if(playerPos.x <= 0){
        playerPos.x = 0;
      }
    }
    if(isPlayerJumping){
       if(playerJumpFrame == 0){
          playerVelocity.y = -4.5;
          playerPos.y -= .1;
        }
        playerVelocity.y += playerAcceleration.y;
        playerJumpFrame++;
    }
      playerPos.y += playerVelocity.y;
  
  }


}

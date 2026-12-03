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
  boolean isPlayerWalking;
  boolean isStandingStill;
  boolean isInAir;
  float playerOriginalJumpPos;
  float playerJumpFrame = 0;
  boolean isPlayerFalling = false;
  
  Player(){
    playerPos = new PVector(0,200);
    playerVelocity = new PVector(0,0);
    playerAcceleration = new PVector(0,0);
    playerSize = new PVector(40,80);
    isStandingStill = true;
    isInAir = false;
    playerIdle = new PImage[4];
    playerIdle[0] = loadImage("Mitsu1Placeholder.png");
    playerIdle[1] = loadImage("Mitsu2Placeholder.png");
    playerIdle[2] = loadImage("Mitsu3Placeholder.png");
    playerIdle[3] = loadImage("Mitsu2Placeholder.png");
    playerWalking = new PImage[5];
  }
  
  void display(){
    image(playerIdle[playerIdleCounter],playerPos.x, playerPos.y, playerSize.x, playerSize.y);
    
    /*checks if the player is moving, and if they are, 
    resets the players idle animation and moves to a walking animation
    */
    if(playerVelocity.x != 0 || playerVelocity.y != 0){
      isStandingStill = false;
      playerIdleCounter = 0;
    } else{
      isStandingStill = true;
      isInAir = false;
      playerJumpFrame = 0;
      isPlayerFalling = false;
    }
    //scrolling through the players Idle andimation 
    if(frameCount % 60 == 0 && isStandingStill){

      if(playerIdleCounter == 3){
        playerIdleCounter = 0;
      }
      else {
        playerIdleCounter++;
      }
    }
  }
  
  
  void jump(){
    if(keyPressed){
      if(key == ' ' && !isInAir){
        if(playerJumpFrame == 0){
          playerOriginalJumpPos = playerPos.y;
        }
        //is the player falling yet? if not keep going up
        if(!isPlayerFalling){
          playerAcceleration.y += .1;
        } else{
          //otherwise, (if they are) go back down!
          playerAcceleration.y += -.1;
        }
        //make the player go
        playerVelocity.y += playerAcceleration.y;
        if(playerPos.y < playerOriginalJumpPos - 80){
          isPlayerFalling = true;
        }
        isInAir = true;
        playerJumpFrame++;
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
  
  }

}

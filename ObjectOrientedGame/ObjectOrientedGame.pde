//Mitsu Platformer
Block[] ground;
Block[][] underGround;
ArrayList<Block> platforms =  new ArrayList<Block>();
Player mitsu;

PImage topGround;
PImage bottomGround;
PImage platformImg;

boolean isOnStartScreen = true;
boolean isOnScreen1 = false;
boolean isOnScreen2 = false;
boolean isOnScreen3 = false;
boolean isOnScreen4 = false;
boolean isOnBossScreen = false;
boolean isOnDeathScreen = false;
boolean onAPlatform = false;

boolean overPlatformInAir = false;


PImage cityBackground;
PImage cloud1;
PImage cloud2;
PImage cloud3;
PImage fullHeart;
PImage missingHeart;

void setup(){
  size(400,400);
  //loading the grass and the dirt images
  topGround = loadImage("BlockTop.jpg");
  bottomGround = loadImage("underGround.jpg");
  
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
   cityBackground = loadImage("cityBackground.png");
   cloud1 = loadImage("cloud1.png");
   cloud2 = loadImage("cloud2.png");
   cloud3 = loadImage("cloud3.png");
   
   fullHeart = loadImage("redHeart.png");
   missingHeart = loadImage("emptyHeart.png");
   
}


void draw(){
 //displaying the ground

imageMode(CORNER);
  background(225, 230, 210); 
  //displaying moving clouds
  image(cloud1, (frameCount % (width + 160)) - 200, 10, 200, 200);
  image(cloud3, ((frameCount * 1.2) % (width + 160)) - 200, -40, 200, 200);
  //checking which screen the player is on to see where the background should be placed, and if the play button should be displayed
  if(isOnStartScreen){
    image(cityBackground, 0,0, 400,400);
    image(loadImage("PlayButton.png"),100,225,200,180);
  }
  else{
    image(cityBackground, 0,-50, 400,400);
    // fade out transition for the pit on screen 3
    fill(0,0,0,100);
    noStroke();
    rect(100, 300, 300, 100);
    rect(100, 320, 300, 100);
    rect(100, 340, 300, 100);
    rect(100, 360, 300, 100);
  }
  image(cloud2, ((frameCount * .5) % (width + 180)) - 210, -100, 200, 200);
//displaying the grass
if(!isOnStartScreen){
  for(int i = 0; i < 10; i+= 1){
    ground[i].display();
  }
//displaying the rest of the ground
  for(int i = 0; i < 2; i+= 1){
    for(int j = 0; j < 10; j++){
      underGround[i][j].display();
    }
  }
  //displaying the pillars of platforms
  for(int i = 0; i < platforms.size(); i++){
      platforms.get(i).display();
  }

  //displaying and moving the player
  mitsu.display();
  mitsu.jump();
  mitsu.move();
  collision();
  nextScreen();  
  falling();
  
  //displaying how much hp the player has
  if(mitsu.health == 3){
    image(fullHeart, 10,10, 50,50);
    image(fullHeart, 60,10, 50,50);
    image(fullHeart, 110,10, 50,50);
  
  }else if(mitsu.health == 2){
    image(fullHeart, 10,10, 50,50);
    image(fullHeart, 60,10, 50,50);
    image(missingHeart, 110,10, 50,50);
  
  }else if(mitsu.health == 1){
    image(fullHeart, 10,10, 50,50);
    image(missingHeart, 60,10, 50,50);
    image(missingHeart, 110,10, 50,50);
  
  }else if(mitsu.health == 0){
    image(missingHeart, 10,10, 50,50);
    image(missingHeart, 60,10, 50,50);
    image(missingHeart, 110,10, 50,50);
  
  }
}
// putting you on the deathscreen and taking you away from all other screens
  if(mitsu.health <= 0){
   isOnDeathScreen = true;
   isOnStartScreen = false;
   isOnScreen1 = false;
   isOnScreen2 = false;
   isOnScreen3 = false;
   isOnScreen4 = false;
   isOnBossScreen = false;

  }
  //displaying the death screen
  if(isOnDeathScreen){
  background(0);
  fill(255);
  textSize(20);
  textFont(createFont("Minecraftia-Regular.ttf", 20));
  text("You Died.", 150,150);
  text("Hit Enter to Restart.", 80,250);
  }
  
  //resetting the first level in case the player died on screen 3
    if(isOnStartScreen){
      for(int i = platforms.size() - 1; i >= 0; i--){
        platforms.remove(i);
      }
        
        ground[4] = new Block(40 * 4,280,topGround);
        ground[5] = new Block(40 * 5,280,topGround);
        underGround[0][4] = new Block(40 * 4,320,bottomGround);
        underGround[0][5] = new Block(40 * 5,320,bottomGround);
        underGround[1][4] = new Block(40 * 4,360,bottomGround);
        underGround[1][5] = new Block(40 * 5,360,bottomGround);
    }
  
}


void keyPressed(){
  /*
    Checks if the player has moved on the x axis and sets their velocity acordingly.
  */
  if(keyPressed){
    if(key == 'd' || key == 'D' || keyCode == RIGHT){
      mitsu.playerVelocity.x = 2;
      mitsu.isPlayerWalking = true;
    }else
    if(key == 'a' || key == 'A' || keyCode == LEFT){
      mitsu.playerVelocity.x = -2;
      mitsu.isPlayerWalking = true;
    }
    //moves the player between death and starting the game.
    if(key == ENTER){
      if(isOnStartScreen && !isOnDeathScreen){
        isOnScreen1 = true;
        isOnStartScreen = false;
      }else if(isOnDeathScreen){
        isOnStartScreen = true;
        isOnDeathScreen = false;
        mitsu.health = 3;
      }
    }
  }

}

void keyReleased(){
  //handles player velocity upon letting go of a key on the x-axis
  if(key == 'a' || key == 'A' || key == 'd' || key == 'D' || keyCode == LEFT || keyCode == RIGHT){
    mitsu.playerVelocity.x = 0;
    mitsu.isPlayerWalking = false;
  }
}

void collision(){
  /*
    handles the player not phasing through the ground after jumping.
    Also handles collision between player and platforms
  */
   //checks if the player is above the ground or platforms
  if(mitsu.playerPos.y + mitsu.playerSize.y < 280 || overPlatformInAir){
    mitsu.isInAir = true;
  }
    //the collison to make sure the player does not fall through the floow
  for(int i = 0; i < ground.length; i++){
    if((ground[i].blockPos.y <= mitsu.playerPos.y + mitsu.playerSize.y) && ((mitsu.playerPos.x + mitsu.playerSize.x >= ground[i].blockPos.x) && mitsu.playerPos.x <= ground[i].blockPos.x + 40)){
      if(!(mitsu.playerPos.y + 75 >= ground[i].blockPos.y)){
      mitsu.playerVelocity.y = 0;
      mitsu.isPlayerJumping = false;
      mitsu.playerPos.y = ground[i].blockPos.y - mitsu.playerSize.y;
      }
    }
  }
  
  for(int i = 0; i < platforms.size(); i++){
    //checks players x position with the platforms y position to see if the player should be above it or not
    if((platforms.get(i).blockPos.y <= mitsu.playerPos.y + mitsu.playerSize.y) && ((mitsu.playerPos.x + mitsu.playerSize.x >= platforms.get(i).blockPos.x + 5) && mitsu.playerPos.x < platforms.get(i).blockPos.x + 35)){
               
      mitsu.playerVelocity.y = 0;
      mitsu.isPlayerJumping = false;  
      mitsu.playerPos.y = platforms.get(i).blockPos.y  - mitsu.playerSize.y;
      mitsu.isInAir = false;
      
      
    }
    //collision for the x axis for platforms
    if(mitsu.playerPos.x + 40 > platforms.get(i).blockPos.x + 1 && mitsu.playerPos.x < platforms.get(i).blockPos.x + 40){
        //checks players y position against the blocks
        if(mitsu.playerPos.y + mitsu.playerSize.y > platforms.get(i).blockPos.y && mitsu.playerPos.y + mitsu.playerSize.y <= platforms.get(i).blockPos.y + 40 && !mitsu.isPlayerJumping){

          if(mitsu.playerPos.x + 40 < platforms.get(i).blockPos.x + 40){
               mitsu.playerPos.x = platforms.get(i).blockPos.x - 40;
          }else if(mitsu.playerPos.x + 40 > platforms.get(i).blockPos.x + 5){
               mitsu.playerPos.x = platforms.get(i).blockPos.x + 40;
          }

        }
     }
     //checking if the player is on a platform or above it
     if(mitsu.playerPos.y + mitsu.playerSize.y < platforms.get(i).blockPos.y && mitsu.playerPos.x + 40 > platforms.get(i).blockPos.x + 1 && mitsu.playerPos.x < platforms.get(i).blockPos.x + 40){
       overPlatformInAir = true;
     }else{
       overPlatformInAir = false;
     }

  
  }
  //the most heinous nested if after undertale
  // checks wich platform is above ground, and finds the closest one to the player that is to the left of them, then moves them there
  if(mitsu.playerPos.y + 40 > 400){
    mitsu.health--;
    float closestPlat = 0;
    for(int i = 0; i < platforms.size(); i++){
      if(!(platforms.size() == i + 1)){
        if(platforms.get(i).blockImage == topGround && platforms.get(i + 1).blockImage == topGround){
          if(platforms.get(i).blockPos.x < mitsu.playerPos.x){
            if(platforms.get(i+1).blockPos.x < mitsu.playerPos.x){
              if(platforms.get(i+1).blockPos.x > platforms.get(i).blockPos.x){
                closestPlat = i;
              }else{
                closestPlat = i + 1;
              }
            }
          }
        }
      }
    }
    mitsu.playerPos.y = 200;
    mitsu.playerPos.x = platforms.get(int(closestPlat)).blockPos.x;
  }
  
  
  
  }

//makes sure the player doesn't float after walking off a platform
void falling(){

  if(mitsu.isPlayerJumping == false){
      //mitsu.playerPos.y += mitsu.playerVelocity.y;
     // mitsu.playerVelocity.y += mitsu.playerAcceleration.y;
     mitsu.playerPos.y += 3;
  }

}
//sets up the next screen by resetting the last one and making alterations to the new one.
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
      //resetting the platforms
      for(int i = platforms.size() - 1; i >= 0; i--){
        platforms.remove(i);
      }
      ground[4] = new Block(0,500,topGround);
      ground[5] = new Block(0,500,topGround);
      underGround[0][4] = new Block(0,500,bottomGround);
      underGround[0][5] = new Block(0,500,bottomGround);
      underGround[1][4] = new Block(0,500,bottomGround);
      underGround[1][5] = new Block(0,500,bottomGround);
      //adding platforms
      //underground platforms
      platforms.add(new Block(40 * 3,400,bottomGround));
      platforms.add(new Block(40 * 6,400,bottomGround));
      platforms.add(new Block(40 * 3,320,bottomGround));
      platforms.add(new Block(40 * 6,320,bottomGround));
      platforms.add(new Block(40 * 3,360,bottomGround));
      platforms.add(new Block(40 * 6,360,bottomGround));
      platforms.add(new Block(40 * 6,280,topGround));
      platforms.add(new Block(40 * 3,280,topGround));
      //above ground platforms
      platforms.add(new Block(0,280,bottomGround));
      platforms.add(new Block(0,240,bottomGround));
      platforms.add(new Block(0,200,topGround));
      
      
    }else if(isOnScreen3){
      isOnScreen4 = true;
      isOnScreen3 = false;
      mitsu.playerPos.x = 0;
      //resetting the ground and platforms
      ground[4] = new Block(40 * 4,280,topGround);
      ground[5] = new Block(40 * 5,280,topGround);
      underGround[0][4] = new Block(40 * 4,320,bottomGround);
      underGround[0][5] = new Block(40 * 5,320,bottomGround);
      underGround[1][4] = new Block(40 * 4,360,bottomGround);
      underGround[1][5] = new Block(40 * 5,360,bottomGround);
      for(int i = platforms.size() - 1; i >= 0; i--){
        platforms.remove(i);
      }
      
    }else if(isOnScreen4){
      isOnStartScreen = true;
      isOnScreen4 = false;
      mitsu.playerPos.x = 0;
    }

  }

  

}

void mousePressed(){
    //the start screen button logic, if the player did not wish to use enter
    if((mouseX >= 100 && mouseX <= 300) && (mouseY > 255 && mouseY < 360)){
      if(isOnStartScreen){
        isOnStartScreen = false;
        isOnScreen1 = true;
      }
    }


}

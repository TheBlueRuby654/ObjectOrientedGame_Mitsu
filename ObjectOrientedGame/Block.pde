public class Block{
  
  PVector blockPos;
  PImage blockImage;
  
  Block(int x, int y, PImage image){
    blockPos = new PVector(x,y);
    blockImage = image;
  }
  //display
  void display(){
    image(blockImage,blockPos.x, blockPos.y, 40, 40);
  
  }
  
  void collision(){
  
  
  }

}

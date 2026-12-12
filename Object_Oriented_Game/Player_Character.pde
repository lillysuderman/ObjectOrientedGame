/////////////////////////////////////////////////////////////////////////////////////
// Resource: Programming platform and jump using processing by John McCaffey
//Link: https://www.youtube.com/watch?v=c9ZxyS2vyiM&t=9s
////////////////////////////////////////////////////////////////////////////////////
int size = 50;

PVector pos = new PVector(400/2 - size/2 , 20);
PVector vel = new PVector(0, 0);
PVector acc = new PVector(0,0);

class Player{
  color c;
  float xpos;
  float ypos;
  float w = 50;
  float h = 50;
  float speed;
  
  boolean connected;
  float g; //gravity

  Player(){
    c = color (0, 0, 255);
    
    connected = false;
    g = 0.6;
  }
  
  void display(){
    fill(c);
    ellipse(pos.x, pos.y, w, h); 
}
void land(float destY){
  vel.y = 0;
  connected = true;
  ypos = destY - h;
}
void move() {
 
  if(goLeft){
    vel.x = -5;
  }
  if(goRight){
    vel.x = 5;
  }
 
  //(John McCffrey, 2015)
  if(!goLeft && !goRight){ // not left or right
    vel.x = 0;
  } else if (goLeft && goRight){  //is left or right
    vel.x = 0;
  }
  if(goUp && connected == true) {
    vel.y = -15;
    connected = false;
  }
  if(connected == false){
    vel.y += g; //apply gravity when not connected to a platform
  }
  if(pos.y > height){
    pos.y = 0;
    vel.y= 0;
  }
  //if(goDown) {
  //  vel.y = 5;
  //}
  //if(!goUp && !goDown){
  //  vel.y = 0;
  //} else if (goUp && goDown){
  //  vel.y = 0;
  //}
    pos.add(vel);
    xpos = pos.x;
    ypos = pos.y;

}
}

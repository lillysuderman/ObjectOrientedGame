int size = 50;
PVector pos = new PVector(400/2 - size/2 , 20);
PVector vel = new PVector(0, 0);
PVector acc = new PVector(0,0);

class Player{
  color c;
  float xpos;
  float ypos;
  float speed;

  Player(){
    c = color (0, 0, 255);
  }
  
  void display(){
    fill(c);
    ellipse(pos.x, pos.y, size, size); 
}

void move() {
 
  if(goLeft){
    vel.x = -5;
  }
  else if(goRight){
    vel.x = 5;
  }
  else {
    vel.x = 0;
  }
    pos.add(vel);

}

// Resources: https://www.youtube.com/watch?v=uYM0lX9cSbs

void jump() { 
  if(keyPressed && (key == 'w')){
    vel.y = -20;
    acc.y = 9.8;
  }
  if (pos.y >= 370) {
    acc.y = 0;
    vel.y = 0;
    pos.y = 370;
  }
  
  pos.add(vel);
  vel.add(acc);
}
}
  

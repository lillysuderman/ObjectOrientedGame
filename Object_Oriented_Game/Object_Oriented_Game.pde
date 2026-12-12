/////////////////////////////////////////////////////////////////////////////////////
// Resource: Programming platform and jump using processing by John McCaffey
//Link: https://www.youtube.com/watch?v=c9ZxyS2vyiM&t=9s
////////////////////////////////////////////////////////////////////////////////////
Player Player1;

boolean goLeft = false;
boolean goRight = false;
boolean goUp = false;
boolean goDown = false;

Platform [] platforms;

void setup(){
  size(400, 400);
  
platforms = new Platform[4];
platforms[0] = new Platform(290, 390);
platforms[1] = new Platform(90, 280);
platforms[2] = new Platform (330, 190);
platforms[3] = new Platform(90, 110);

Player1 = new Player();
}

void draw(){
  
  background(0);

//(John McCffrey, 2015)
Player1.connected = false;

for(int i = 0; i < platforms.length; i++){
  platforms[i].display();
  if(platIntersect(Player1, platforms[i])){ 
  Player1.land(platforms[i].ypos);
}
}

Player1.display();
Player1.move();

}

//(John McCffrey, 2015)
boolean platIntersect(Player p1, Platform p2) {
  //what is the dis on x-axis
  float disX = p1.xpos - p2.xpos;
  //what is the dis on y-axis
  float disY = p1.ypos - p2.ypos;
  
  //what is the combined half-widths
  float combinedHW = p1.w/2 + p2.w/2;
  //what is the combined half-heights
  float combinedHH = p1.h/2 + p2.h/2;
  
  //check for intersection on x and y
  if(abs(disX) < combinedHW && abs(disY) < combinedHH) {
      return true;
    } else{
      return false;
}
}

void keyPressed(){
if(key == 'a' || keyCode == LEFT) {
goLeft = true;
}

if(key == 'd' || keyCode == RIGHT) {
goRight = true;
}

if(key == 'w' || keyCode == UP) {
goUp = true;
}
}
    
void keyReleased(){
if(key == 'a' || keyCode == LEFT) {
goLeft = false;
}

if(key == 'd' || keyCode == RIGHT) {
goRight = false;
}

if(key == 'w' || keyCode == UP) {
goUp = false;
}
}

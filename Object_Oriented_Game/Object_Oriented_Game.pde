
//Step 1 Declare an Object
Platform myPlatform1;
Platform myPlatform2;
Platform myPlatform3;
Platform myPlatform4;

Player Player1;

boolean goLeft = false;
boolean goRight = false;
boolean goUp = false;
boolean goDown = false;


void setup(){
  size(400, 400);
  
// Step 2 Initialize The object
myPlatform1 = new Platform(340, height/1.5);
myPlatform2 = new Platform(width/2.5, 370);
myPlatform3 = new Platform(width/4, height/2.5);
myPlatform4 = new Platform(340, height/4);

Player1 = new Player();
}

void draw(){
  
  background(0);

//Step 3 call methods on the object
myPlatform1.display();
myPlatform2.display();
myPlatform3.display();
myPlatform4.display();

Player1.display();
Player1.move();


//Intersection for platform 1
if(platIntersect( Player1, myPlatform1)){ 
  fill(255, 255, 0, 100);
  rect(width/2, height/2, width, height);
  Player1.land(myPlatform1.ypos);
}else{
  Player1.connected = false;
}
//Intersection for platform 2
if(platIntersect( Player1, myPlatform2)){
  fill(255, 255, 0, 100);
  rect(width/2, height/2, width, height);
  Player1.land(myPlatform2.ypos);
}
//Intersection for platform 3
if(platIntersect( Player1, myPlatform3)){
 fill(255, 255, 0, 100);
  rect(width/2, height/2, width, height);
  Player1.land(myPlatform3.ypos);
}
//Intersection for platform 4
if(platIntersect( Player1, myPlatform4)){
  fill(255, 255, 0, 100);
  rect(width/2, height/2, width, height);
  Player1.land(myPlatform4.ypos);
}
//(John McCffrey, 2015)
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

if(key == 's' || keyCode == DOWN) {
goDown = true;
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

if(key == 's' || keyCode == DOWN) {
goDown = false;
}

}

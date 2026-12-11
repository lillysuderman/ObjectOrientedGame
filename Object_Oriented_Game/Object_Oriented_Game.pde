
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

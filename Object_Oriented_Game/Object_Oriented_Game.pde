/////////////////////////////////////////////////////////////////////////////////////
// Resource: Programming platform and jump using processing by John McCaffey
//Link: https://www.youtube.com/watch?v=c9ZxyS2vyiM&t=9s
////////////////////////////////////////////////////////////////////////////////////
Player Player1;
Spikes spikes;
Win End;

boolean goLeft = false;
boolean goRight = false;
boolean goUp = false;
boolean goDown = false;

boolean gameOver = false;
boolean gameWin = false;

Platform [] platforms;

void setup(){
  size(400, 400);
  
platforms = new Platform[4];
platforms[0] = new Platform(290, 370);
platforms[1] = new Platform(90, 280);
platforms[2] = new Platform (330, 170);
platforms[3] = new Platform(90, 100);

Player1 = new Player();

spikes = new Spikes(150, 390);

End = new Win(50, 52);
}

void draw(){
  
  background(0);
  
  if(gameOver){
    drawEndScreen();
    return;
  }
  
  if(gameWin){
    drawWinScreen();
    return;
  }

//(John McCffrey, 2015)
Player1.connected = false;

for(int i = 0; i < platforms.length; i++){
  platforms[i].display();
  if(platIntersect(Player1, platforms[i])){ 
  Player1.land(platforms[i].ypos);
}
}

if(hitSpikes(Player1, spikes)){ 
 gameOver = true;
} else if(hitEnd(Player1, End)){ 
 gameWin = true;
}

End.display();

Player1.display();
Player1.move();

spikes.display();

}

void resetGame(){
  pos.set(290, 295); //https://processing.org/reference/set_.html
  vel.set(0,0);
  Player1.xpos = pos.x; //sync so collision checks the new pos
  Player1.ypos = pos.y;
  Player1.connected = false;
  gameOver = false;
  gameWin = false;
}


//(John McCffrey, 2015)
//platform intersection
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
// spike intersection

boolean hitSpikes(Player p, Spikes s){
  //what is the dis on x-axis
  float disX = p.xpos - s.xpos;
  //what is the dis on y-axis
  float disY = p.ypos - s.ypos;
  
  //what is the combined half-widths
  float combinedHW = p.w/2 + s.w/2;
  //what is the combined half-heights
  float combinedHH = p.h/2 + s.h/2;
  
  //check for intersection on x and y
  if(abs(disX) < combinedHW && abs(disY) < combinedHH) {
      return true;
    } else{
      return false;
}
}

// end state intersection

boolean hitEnd(Player p, Win e){
  //what is the dis on x-axis
  float disX = p.xpos - e.xpos;
  //what is the dis on y-axis
  float disY = p.ypos - e.ypos;
  
  //what is the combined half-widths
  float combinedHW = p.w/2 + e.w/2;
  //what is the combined half-heights
  float combinedHH = p.h/2 + e.h/2;
  
  //check for intersection on x and y
  if(abs(disX) < combinedHW && abs(disY) < combinedHH) {
      return true;
    } else{
      return false;
}
}

void keyPressed(){
  
if(key == ' ' && (gameOver || gameWin)){
  resetGame();
}
  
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

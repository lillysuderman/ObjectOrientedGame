// class name
class Platform { 
// data
  color c;
  float xpos;
  float ypos;

//constructior
   Platform(float tempXpos, float tempYpos){
     c = color(255);
     xpos = tempXpos;
     ypos = tempYpos;
   }
 
// functionality
   void display() {
     rectMode(CENTER);
     fill(c);
     rect(xpos, ypos, 140, 20);
   }
   
   
}

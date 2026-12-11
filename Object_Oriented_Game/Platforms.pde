// class name
class Platform { 
// data
  color c;
  float xpos;
  float ypos;

//constructior
   Platform(float startXpos, float startYpos){
     c = color(255);
     xpos = startXpos;
     ypos = startYpos;
   }
 
// functionality
   void display() {
     rectMode(CENTER);
     fill(c);
     rect(xpos, ypos, 140, 20);
   }
   
   
}

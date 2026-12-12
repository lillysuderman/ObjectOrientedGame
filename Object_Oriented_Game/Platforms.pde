// class name
class Platform { 
// data
  color c;
  float xpos;
  float ypos;
  float w = 140;
  float h = 20;

//constructior
//(John McCffrey, 2015)
   Platform(float startXpos, float startYpos){
     c = color(255);
     xpos = startXpos;
     ypos = startYpos;
   }
 
// functionality
   void display() {
     rectMode(CENTER);
     fill(c);
     rect(xpos, ypos, w, h);
   }
   
   
}

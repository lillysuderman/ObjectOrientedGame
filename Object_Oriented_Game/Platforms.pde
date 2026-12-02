// class name
class Platform { 
// data
  color c;
  float xpos;
  float ypos;

//constructior
   Platform(){
     c = color(255);
     xpos = 340;
     ypos = height/2;
   }
 
// functionality
   void display() {
     rectMode(CENTER);
     fill(c);
     rect(xpos, ypos, 120, 20);
   }
}

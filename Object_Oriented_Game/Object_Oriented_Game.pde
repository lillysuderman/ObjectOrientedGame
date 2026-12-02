//Here is my project 4 
//Step 1 Declare an Object
Platform myPlatform1;
Platform myPlatform2;

void setup(){
  size(400, 400);
  
// Step 2 Initialize The object
myPlatform1 = new Platform();
}

void draw(){
  background(0);

//Step 3 call methods on the object
myPlatform1.display();
}

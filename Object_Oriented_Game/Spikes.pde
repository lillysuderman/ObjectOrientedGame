class Spikes{
  color c;
  float xpos;
  float ypos;
  float w = 20;
  float h = 20;
  
  Spikes(float x, float y){
    c = color(255,0,0);
    xpos = x;
    ypos = y;
  }
  
  void display(){
    fill(c);
    for(int x = 0; x < width; x += w){ //loop to draw spikes
      triangle(x, height, x + w/2, height - h, x + w, height);
    }
  }
}

void drawEndScreen(){
  fill(255, 0, 0);
  textAlign(CENTER, CENTER); //https://processing.org/reference/textAlign_.html
  textSize(36);
  text("GAME OVER", width/2, height/2 - 20);
  
  fill(255);
  textSize(16);
  text("Press SPACE to restart", width/2, height/2 + 20);
}
  
  

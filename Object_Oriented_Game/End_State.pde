class Win{
  color c;
  float xpos;
  float ypos;
  float w = 40;
  float h = 70;
  
  Win(float x, float y){
    c = color(0,255,0);
    xpos = x;
    ypos = y;
  }
  
  void display(){
    fill(c);
    rect(xpos, ypos, w, h);
}
}

void drawWinScreen(){
  fill(0, 255, 0);
  textAlign(CENTER, CENTER); //https://processing.org/reference/textAlign_.html
  textSize(36);
  text("YOU WIN", width/2, height/2 - 20);
  
  fill(255);
  textSize(16);
  text("Press SPACE to restart", width/2, height/2 + 20);
}

  

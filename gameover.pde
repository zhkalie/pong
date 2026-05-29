void gameover() {
  success.play();
  
  background(c);
  
  
  if(sr > sl) {
    text("right side wins!", width/2, 200);
  } else if (sl > sr) {
    text("left side wins!", width/2, 200);
  }
 
  text("click anywhere to", 400, 300);
  text("play again!!", 400, 400);
}

void gameoverclick(){
    mode = intro;
    sl = 0;
    sr = 0;
    music.rewind();
  
}

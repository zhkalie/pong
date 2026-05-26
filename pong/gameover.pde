void gameover() {
  success.play();
  
  if(rs > ls) {
    text("righte side wins!", width/2, 200);
  } else if (ls > rs) {
    text("left side wins!", width/2, 200);
  }
  
  text("click anywhere to play again!!", 400, 300);
}

void gameoverclick(){
    mode = intro;
    music.rewind();
  
}

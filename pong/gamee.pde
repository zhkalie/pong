void game() {
  background(b);
  
  stroke(c);
  line(400, 0, 400, 600);
  
  // draw paddless
  fill(255);
  circle(lx, ly, ld);
  circle(rx, ry, rd);
  
  //moving paddles
  if (wk == true) ly = ly - 5;
  if (sk == true) ly = ly + 5;
  if (uk == true) ry = ry - 5;
  if (dk == true) ry = ry + 5;
  
  //ball
  fill(255);
  circle(bx, by, bd);
  
  //moving ball 
  bx = bx + vx;
  by = by + vy;
  
  if (bx < bd/2 || bx > width - bd/2) {
    
  }
  
  if (by < bd/2 || by > height - bd/2) {
    vy = vy * -1;
  }
  
  //ls
  textSize(80);
  text(sl, 200, 80);
  
  
  //rs
  textSize(80);
  text(sr, 600, 80);

}

void gameclick(){
  if ( mouseX > 0 && mouseX < 800 && mouseY > 0 && mouseY < 600) {
    mode = pause;
  }
}

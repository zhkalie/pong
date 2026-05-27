void game() {
  background(b);
  
  stroke(c);
  line(400, 0, 400, 600);
  
    //score
  textSize(80);
  text(ls, 200, 80);
  text(sr, 600, 80);
  
  if(bx < 0) {
    sr++;
    bx = width/2;
    by = height/2;
    
  }
  
  if(bx > 800) {
    ls++;
    bx = width/2;
    by = height/2;
    
    
  }
  
  // draw paddless
  fill(255);
  circle(lx, ly, ld);
  circle(rx, ry, rd);
  
  //moving paddles
  if (wk == true) ly = ly - 5;
  if (sk == true) ly = ly + 5;
  
  if(AI == false) {
    if (uk == true) ry = ry - 5;
    if (dk == true) ry = ry + 5;
  //} else {
  //  if (bx = rs) {
  //    if (by > ry) {
  //      ry = by;
  //    } 
  //    if (by < ry) {
  //      ry = by;
  //    }
  //  }
  }
  
  //ball
  fill(255);
  circle(bx, by, bd);
  
  //moving ball 
  bx = bx + vx;
  by = by + vy;
  
  
  if (by < bd/2 || by > height - bd/2) {
    vy = vy * -1;
  }    
  
  if( dist(lx, ly, bx, by) <ld/2 + bd/2) {
    vx = (bx - lx)/10;
    vy = (by - ly)/10;
  }
  
  if( dist(rx, ry, bx, by) < rd/2 + bd/2) {
    vx = (bx - rx)/10;
    vy = (by - ry)/10;
  }
  
  

  
  
  
  //timer
  textSize(80);
  text(timer, 600, 500);
  //timer = timer - 1;
  
  

}

void gameclick(){
  if ( mouseX > 0 && mouseX < 800 && mouseY > 0 && mouseY < 600) {
    mode = pause;
  } else {
  if(timer == 0) mode = gameover;
  }
}

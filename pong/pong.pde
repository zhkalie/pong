
//framework
int mode;
final int intro = 0;
final int game = 1;
final int pause = 2;
final int gameover = 3;

//variables
float lx, ly, ld, rx, ry, rd; //for paddles
float bx, by, bd; // for ball



void setup() {
  size(800, 600);
  mode = game;
  
  
  //start paddles
  lx = 0;
  ly = height/2;
  ld = 200;
  
  rx = width;
  ry = height/2;
  rd = 200;
  
  //start ball
  bx = width/2;
  by = height/2;
  bd = 100;
}

void draw() {
  if (mode == intro) {
    intro();
  }else if (mode == game) {
    game();
  }else if (mode == pause) {
    pause();
  }else if (mode == gameover) { 
    gameover();
  }else {
    println("Error: Mode = " + mode);
  }
}

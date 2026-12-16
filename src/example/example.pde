/*! 
 * Copyright (c) 2026 ripity
 * Released under the MIT Licence
 * https://github.com/ripity/sketchbook-cp
 */

void setup() {
  size(1280, 720);
  background(#FFFF00);
  noStroke();
  fill(#0000FF);
}

void draw() {
  background(#FFFF00);
  int step = 5;
  for(int x = 0; x <= width; x += step) {
    for(int y = 0; y <= height; y += step) {
      float nf = noise(x * 0.005, y * 0.005, frameCount * 0.01);
      float sz = nf * step * 2;
      float rad = nf * PI * 2;
      if(sz > step * 0.5) {
        pushMatrix();
        translate(x, y);
        rotate(rad);
        ellipse(0, 0, sz * nf, sz);
        popMatrix();
      }
    }
  }
}

void keyPressed() {
  saveFrame("../../media/images/noise_wonder_####.jpg");
}

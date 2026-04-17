/*
Estudiante: Santillan Thiago Joaquin
Legajo: 127027/1
Comision: 3
Tema: Mural de camino a casa
*/

PImage mural;

void setup() {
  size(800, 400);
  mural = loadImage("bigote.jpeg");
}

void draw() {
  noStroke();
  background(219, 201, 155); //FONDO

  //FONDO2
  push();
  fill(#CB5B4E);
  rect(592, 19, 450, 50);
  pop();

  //Don Ramon
  image(mural, 0, 0, 400, 400);

  //Cuello
  rectMode(CENTER);
  rect(640, 380, 75, 90);

  //Gorro exterior
  push();
  fill(#7CA2E3);
  ellipse(630, 140, 205, 175);
  pop();

  //Gorro exteriorarriba
  push();
  fill(#7CA2E3);
  rect(630, 55, 150, 100);
  pop();

  //Gorro parte interna
  push();
  fill(#151C29);
  ellipse(630, 140, 195, 165);
  pop();

  //OREJAS
  circle(568, 199, 47);
  circle(700, 199, 47);

  //cara
  beginShape();
  vertex(585, 286); //1
  vertex(691, 286); //2
  vertex(706, 230); //3
  vertex(702, 175); //4
  vertex(687, 141); //5
  vertex(681, 95); //6
  vertex(632, 67); //7
  vertex(578, 98); //8
  vertex(575, 141); //9
  vertex(564, 175); //10
  vertex(562, 230); //11
  endShape(CLOSE);

  //Bigote
  push();
  fill(0);
  rect(637, 275, 98, 20);
  pop();

  // Nariz
  push();
  fill(#DEE7F5);
  quad(620, 155, 640, 155, 651, 255, 622, 259);
  pop();

  //Sombra de la pera
  push();
  fill(#757A83);
  quad(677, 343, 602, 343, 620, 360, 660, 360);
  pop();

  //pera
  quad(585, 285, 691, 285, 677, 343, 602, 343);

  //cejas
  push();
  fill(0);
  rect(599, 137, 36, 16);
  pop();

  push();
  fill(0);
  rect(664, 138, 36, 16);
  pop();

  //FLECHA
  push();
  stroke(#D62709);
  strokeWeight(2);
  quad(480, 348, 582, 303, 593, 327, 487, 365);
  pop();

  push();
  stroke(#D62709);
  strokeWeight(2);
  line(690, 338, 724, 364);
  pop();

  push();
  stroke(#D62709);
  strokeWeight(2);
  triangle(740, 278, 726, 358, 760, 278);
  pop();

  push();
  stroke(#D62709);
  strokeWeight(2);
  triangle(726, 279, 772, 279, 750, 233);
  pop();

  //Coordenadas
  push();
  fill(0);
  textSize(30);
  text(mouseX + "," + mouseY, 40, 40);
  pop();
}

void mousePressed() {
  println(mouseX + "," + mouseY);
}

//FIGURAS DE LA PANTALLA 1//----------------------------------------------

void cuadroTexto1() {
  rectMode(CENTER);
  strokeWeight(3);
  rect(320, 240, tamX, tamY);
  texto1();
  animacionCuadro1(20);
  //dibuja un cuadro para el texto
}

void cabecitas1() {
  cabezasSideBySide(300, 130);
  animacionCabezas(10);
  //dibuja y anima las cabezas
}

//FIGURAS DE LA PANTALLA 2//----------------------------------------------
void cuadroDeTexto_2() {
  rect(320, 240, tamX, tamY);
  animacionDelCuadro_2(20);
  texto2();
}

//FIGURAS DE LA PANTALLA 3//----------------------------------------------
void cuadroDeTexto_3() {
  rect(320, 240, tamX, tamY);
  animacionDelCuadro_3(10);
  texto3();
}

//FIGURAS DE LA PANTALLA 4//----------------------------------------------
void cuadroDeTexto_4() {
  rect(460, 240, tamX, tamY);
  animacionDelCuadro_4(20);
  texto4();
}

//FIGURAS DE LA PANTALLA 5//----------------------------------------------
void cuadroDeTexto_5() {
  rect(460, 240, tamX, tamY);
  animacionDelCuadro_5(20);
  texto5();
}

//FIGURAS DE LA PANTALLA 6//----------------------------------------------
void cuadroDeTexto_6() {
  rect(posX, posY, 200, 380);
  animacionesDelCuadro_6(15);
  texto6();
}

//FIGURAS DE LA PANTALLA 7//----------------------------------------------
void cuadroDeTexto_7() {
  rect(posX, posY, 200, 380);
  animacionesDelCuadro_7(15);
  texto7();
}

//FIGURAS DE LA PANTALLA 8//----------------------------------------------
void botonReiniciar() {
  push();
  strokeWeight(6);
  fill(#FF4343);
  rect(320, 240, 300, 100);
  pop();
  texto8();
}

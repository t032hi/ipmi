/*
Estudiante: Santillan Thiago Joaquin
Legajo: 127027/1
Comision: 3
Tema: OpArt con Funciones y Ciclo For.

Link del video: https://youtu.be/2o9pc3VoMWY
*/


float cant;
color color1, color2, colorA, colorB, colorC, colorD;
PImage original;
float tamCirculosAncho = 9.5; //el tamaño de los circulos.
float tamCirculosAlto = 9.5;
float offsetCirculos = 6; //Para que los circulos esten adentro de los cuadrados.
float estadoA = 0;

void setup() {
  size(800, 400);
  cant = 11;
  color1 = color(255);
  color2 = color(0);
  colorA = color(9, 216, 149);
  colorB = color(3, 22, 88);
  colorC = color(5, 44, 255);
  colorD = color(255, 218, 5);
  original = loadImage("referencia.JPEG");
}

void draw() {
  background(255);
  noStroke();
  tableroDeAjedrez(400, 0, 400);
  image(original, 0, 0);
}

void tableroDeAjedrez(float x_, float y_, float ancho_) {
  float anchoCuadrado = ancho_ / cant; //Tamaño de los cuadrados (anchos). Asi un cuadrado se genera cuando termina otro
  float filasDeAbajo = anchoCuadrado;  //Para generar las filas de abajo.
  color colorActual; //Es una variable que permitira almacenar el valor de una vuelta.
  pushMatrix();
  translate(x_, y_);
  for (int j=0; j<cant; j++ ) {
    for (int i=0; i<cant; i++) {
      float posX = i * anchoCuadrado;
      float posY = j * filasDeAbajo;
      if (j%2==0) {       //Para que tambien se figje en las filas de abajo.
        if (esPar(i)) {  //Si esta cuenta es par...
          colorActual = color1;   //Entonces se pinta y guarda blanco
        } else {
          colorActual = color2;   //Sino, se pintara y guardara negro
        }
      } else {
        if (esImpar(i)) {    //Para que las filas de abajo empience con otro orden.
          colorActual = color1;
        } else {
          colorActual = color2;
        }
      }
      fill(colorActual);
      rect(posX, posY, anchoCuadrado, anchoCuadrado);
      //Se dibuja los patrones (ORDENADOS ALFABETICAMENTE)
      if ((i < 5 && j > 5 && j<11) || (i > 5 && i < 11 && j<5 && j<11)) {
        patronA(posX, posY, offsetCirculos, anchoCuadrado, tamCirculosAncho, tamCirculosAlto, colorActual);
      } else if ((i < 5 && j < 5) || (i > 5 && i < 11 && j>5 && j<11 )) {
        patronB(posX, posY, offsetCirculos, anchoCuadrado, tamCirculosAncho, tamCirculosAlto, colorActual);
      } else if (seEncuentraArriba(i, j)) {
        patronC(posX, posY, offsetCirculos, anchoCuadrado, tamCirculosAncho, tamCirculosAlto, colorActual);
      } else if (seEncuentraAbajo(i, j)) {
        patronD(posX, posY, offsetCirculos, anchoCuadrado, tamCirculosAncho, tamCirculosAlto, colorActual);
      } else if (seEncuentraEnDerecha(i, j)) {
        patronE(posX, posY, offsetCirculos, anchoCuadrado, tamCirculosAncho, tamCirculosAlto, colorActual);
      } else if (seEncuentraEnIzquierda(i, j)) {
        patronF(posX, posY, offsetCirculos, anchoCuadrado, tamCirculosAncho, tamCirculosAlto, colorActual);
      }
    }
  }
  popMatrix();
}

void mousePressed() {
  if (mouseButton == LEFT) {
    aumentarTamaños();
  }
}

void keyPressed() {
  if (key == 'a') {
    cambiarOffsets();
  }
  if (key == 'r') {
    reiniciarEstados();
  }
  if (key == 'd') {
    estadoA = estadoA + 1;
    cambiarColores();
  }
}

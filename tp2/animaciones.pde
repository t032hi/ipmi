//Animaciones
int tamX, tamY;
float posX, posY;

//ANIMACIONES PARA LA PANTALLA 1 ---------------------------------------------------------------------------------

void animacionCuadro1(int velocidad)
  //Anima el cuadro ya mencionado anteriormente.
{
  //Se establece tamaño, dentro de alto y ancho se colocan parametros que indicaran el tamaño final (hasta donde deben crecer)
  if (esUnAnchoMenor(480)) {
    aumentarAncho(velocidad);
  }
  if (esUnAltoMenor(240)) {
    aumentarAlto(velocidad);
  }
}

void animacionCabezas(float velocidad) {
  //Se establece la posicion final en el eje Y, es decir, hasta donde quiero bajar en este caso.)
  if (siQuieroBajar(55)) {
    moverHaciaAbajo(velocidad);
  }
}

//ANIMACIONES PANTALLA 2 ---------------------------------------------------------------------------------

void animacionDelCuadro_2(int velocidad) {
  if (esUnAnchoMenor(400)) {
    aumentarAncho(velocidad);
  }
  if (esUnAltoMenor(200)) {
    aumentarAlto(velocidad);
  }
}

void animacionDeKong(int velocidad) {
  if (siVoyDerecha(320)) {
    moverAlaDerecha(velocidad);
  }
}

//ANIMACIONES PANTALLA 3 ---------------------------------------------------------------------------------

void animacionDelCuadro_3(int velocidad) {
  if (esUnAnchoMenor(300)) {
    aumentarAncho(velocidad);
  }
  if (esUnAltoMenor(100)) {
    aumentarAlto(velocidad);
  }
}

//ANIMACIONES PANTALLA 4 ---------------------------------------------------------------------------------

void animacionDelCuadro_4(int velocidad) {
  if (esUnAnchoMenor(200)) {
    aumentarAncho(velocidad);
  }
  if (esUnAltoMenor(380)) {
    aumentarAlto(velocidad);
  }
}

void vocalistaMoviendose(int velocidad) {
  if (siQuieroIrArriba(240)) {
    moverHaciaArriba(velocidad);
  }
}

//ANIMACIONES PANTALLA 5 ---------------------------------------------------------------------------------

void animacionDelCuadro_5(int velocidad) {
  if (esUnAnchoMenor(200)) {
    aumentarAncho(velocidad);
  }
  if (esUnAltoMenor(380)) {
    aumentarAlto(velocidad);
  }
}

void liderMoviendose(int velocidad) {
  if (siQuieroIrArriba(240)) {
    moverHaciaArriba(velocidad);
  }
}

//ANIMACIONES PANTALLA 6 ---------------------------------------------------------------------------------

void animacionesDelCuadro_6(int velocidad){
  if (siQuieroIrArriba(240)) {
    moverHaciaArriba(velocidad);
  }
}


void animacionDeNoodles(int velocidad) {
  if (esUnAnchoMenor(250)) {
    aumentarAncho(velocidad);
  }
  if (esUnAltoMenor(300)) {
    aumentarAlto(velocidad);
  }
}

//ANIMACIONES PANTALLA 7 ---------------------------------------------------------------------------------

void animacionesDelCuadro_7(int velocidad){
  if (siQuieroIrArriba(240)) {
    moverHaciaArriba(velocidad);
  }
}

void animacionDeRussel(int velocidad) {
  if (esUnAnchoMenor(250)) {
    aumentarAncho(velocidad);
  }
  if (esUnAltoMenor(300)) {
    aumentarAlto(velocidad);
  }
}

//ANIMACIONES DE ALTURA ---------------------------------------------------------------------------------

void aumentarAncho(int v) {
  //Permite aumentar el ancho eligiendo una velocidad en especifico.
  tamX = tamX + v;
}

void aumentarAlto(int v) {
  //Permite aumentar el alto eligiendo una velocidad en especifico.
  tamY = tamY + v;
}

void ancho(int ancho_) {
  //Establece el valor original del ANCHO.
  tamX = ancho_ ;
}

void alto(int alto_) {
  //Establece el valor original del ALTO.
  tamY = alto_ ;
}

boolean esUnAnchoMenor(int tamX_final) {
  //Detecta si el ANCHO elegido es menor al tamaño final que se elija.
  boolean check = tamX < tamX_final;
  return check;
}

boolean esUnAltoMenor(int tamY_final) {
  //Detecta si el ALTO elegido es menor al tamaño final que se elija.
  boolean check = tamY < tamY_final;
  return check;
}

//ANIMACIONES DE POSICION

void moverHaciaAbajo(float velocidad) {
  //Permite mover la figura hacia abajo eligiendo una velocidad para dicha accion.
  posY = posY + velocidad;
}

void moverHaciaArriba(float velocidad) {
  //Permite mover la figura hacia arriba eligiendo una velocidad para dicha accion.
  posY = posY - velocidad;
}

void moverAlaDerecha(float velocidad) {
  //Permite mover la figura a la derecha eligiendo una velocidad para dicha accion.
  posX = posX + velocidad;
}

void moverAlaIzquierda(float velocidad) {
  //Permite mover la figura a la izquierda eligiendo una velocidad para dicha accion.
  posX = posX - velocidad;
}

boolean siQuieroIrArriba(int posFinal) {
  //Para ir arriba. El parametro indicara la posicion en Y final.
  boolean arriba = posY > posFinal;
  return arriba;
}

boolean siQuieroBajar(int posFinal) {
  //Para ir abajo. El parametro indicara la posicion en Y final.
  boolean abajo = posY < posFinal;
  return abajo;
}

boolean siVoyDerecha(int posFinal) {
  //Para ir a la derecha. El parametro indicara la posicion en X final.
  boolean derecha = posX < posFinal;
  return derecha;
}

boolean siVoyIzquierda(int posFinal) {
  //Para ir a la izquierda. El parametro indicara la posicion en X final.
  boolean izquierda = posX > posFinal;
  return izquierda;
}

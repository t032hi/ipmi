void patronA(float x_, float y_, float offset_, float anchito_, float anchoCirculo_, float altoCirculo_, color color_) {  //El que empieza desde la esquina superior IZQUIERDA.
  color puntosInvertidos = invertirColores(color_); //Guarda el valor o color de esa funcion de inversion.
  fill(puntosInvertidos); //Para pintar esos puntos
  ellipse( (x_+offset_), (y_+offset_), anchoCirculo_, altoCirculo_);
  ellipse( (x_+anchito_)-offset_, (y_+anchito_)-offset_, anchoCirculo_, altoCirculo_) ;
  //Cuentas originales
  //ellipse(posX + offsetCirculos, posY + offsetCirculos, 10, 10);
  //ellipse((posX + anchoCuadrado) - offsetCirculos, (posY + anchoCuadrado) - offsetCirculos, 10, 10);
}

void patronB(float x_, float y_, float offset_, float anchito_, float anchoCirculo_, float altoCirculo_, color color_) { //El que empieza en la esquina superior DERECHA
  color puntosInvertidos = invertirColores(color_);
  fill(puntosInvertidos);
  ellipse( (x_ + offset_), (y_+anchito_)-offset_, anchoCirculo_, altoCirculo_);
  ellipse( (x_+anchito_)-offset_, (y_+offset_), anchoCirculo_, altoCirculo_);
  //Cuentas originales
  //1ro (posX + offset, (posY+ancho)-offset, tam, tam)
  //2do ( (posX+ancho)-offset, posY+offset, tam, tam )
}

void patronC(float x_, float y_, float offset_, float anchito_, float anchoCirculo_, float altoCirculo_, color color_) {  //Los dos puntos que miran hacia ABAJO.
  color puntosInvertidos = invertirColores(color_);
  fill(puntosInvertidos);
  ellipse( (x_+offset_), (y_+anchito_)-offset_, anchoCirculo_, altoCirculo_);
  ellipse( (x_+anchito_)-offset_, (y_+anchito_)-offset_, anchoCirculo_, altoCirculo_);
  //Cuentas originales
  //1ro ( (posX + off), (posY+ancho)-off, tam, tam )
  //2do ( (posX+ancho)-off, (posY+ancho)-off, tam, tam )
}

void patronD(float x_, float y_, float offset_, float anchito_, float anchoCirculo_, float altoCirculo_, color color_){  //Los dos puntos que miran hacia ARRIBA.
  color puntosInvertidos = invertirColores(color_);
  fill(puntosInvertidos);
  ellipse( (x_+offset_), (y_+offset_), anchoCirculo_, altoCirculo_);
  ellipse( (x_+anchito_)-offset_, (y_+offset_), anchoCirculo_, altoCirculo_);
  //Cuentas originales
  //1ro ( (posX + off), (posY+off), tam, tam )
  //2do ( (posX+ancho)-off, (posY+off), tam, tam )
}

void patronE(float x_, float y_, float offset_, float anchito_, float anchoCirculo_, float altoCirculo_, color color_){  //Los que miran hacia la DERECHA
  color puntosInvertidos = invertirColores(color_);
  fill(puntosInvertidos);
  ellipse( (x_+anchito_)-offset_, (y_+offset_), anchoCirculo_, altoCirculo_);
  ellipse( (x_+anchito_)-offset_, (y_+anchito_)-offset_, anchoCirculo_, altoCirculo_);
  //Cuentas originales
  //1ro ( (posX+ancho)-off, (posY+off), tam, tam)
  //2do ( (posX+ancho)-off, (posY+ancho)-off, tam, tam)
}

void patronF(float x_, float y_, float offset_, float anchito_, float anchoCirculo_, float altoCirculo_, color color_){ //Los que miran hacia la IZQUIERDA
  color puntosInvertidos = invertirColores(color_);
  fill(puntosInvertidos);
  ellipse( (x_+offset_), (y_+offset_), anchoCirculo_, altoCirculo_);
  ellipse( (x_+offset_), (y_+anchito_)-offset_, anchoCirculo_, altoCirculo_);
  //Cuentas originales
  //1ro ( (posX+off), (posY+off), tam, tam)
  //2do ( (posX+off), (posY+ancho)-off, tam, tam)
}

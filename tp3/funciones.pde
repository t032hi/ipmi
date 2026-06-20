color invertirColores(color colorDelFondo_) {  //Comparamos el color del cuadrado actual para devolver su contrario.
  if (colorDelFondo_ == color1) {
    return color2;
  } else {
    return color1;
  }
}

boolean esPar(float n_) {
  if (n_%2 == 0) {
    return true;
  } else {
    return false;
  }
}

boolean esImpar(float n_) {
  if (n_%2 != 0) {
    return true;
  } else {
    return false;
  }
}

boolean seEncuentraArriba(float i_, float j_) {
  if (i_ > 4 && i_ < 6 && j_ < 5) {
    return true;
  } else {
    return false;
  }
}

boolean seEncuentraAbajo(float i_, float j_) {
  if (i_ > 4 && i_ < 6 && j_ > 5 && j_ < 11) {
    return true;
  } else {
    return false;
  }
}

boolean seEncuentraEnDerecha(float i_, float j_) {
  if (i_ < 5 && j_ > 4 && j_ < 6) {
    return true;
  } else {
    return false;
  }
}

boolean seEncuentraEnIzquierda(float i_, float j_) {
  if (i_ > 5 && i_ < 11 && j_ > 4 && j_ < 6) {
    return true;
  } else {
    return false;
  }
}

void cambiarColores() {
  if (estadoA == 1) {
    color1 = colorA;
    color2 = colorB;
  } else if (estadoA >=2){
    color1 = colorC;
    color2 = colorD;
  }
}

void cambiarOffsets() {
  offsetCirculos = random(1, 7);
}

void aumentarTamaños() {
  tamCirculosAncho = random(20, 28);
  tamCirculosAlto = random(20, 28);
}

void reiniciarEstados() {
  color1 = color(255);
  color2 = color(0);
  tamCirculosAncho = 9.5;
  tamCirculosAlto = 9.5;
  offsetCirculos = 6;
  estadoA = 0;
}

int estado;
int contador;

//La diapositiva en si-------------------------------------------------------------------
void diapositiva() {
  cambiarDiapositivas();
}

void cambiarDiapositivas() {
  //Pasa de una pantalla a otra, utilizando "estado" como referencia para ello.
  if (estado == 0) {
    dibujarPantallaInicial();
  } else if (estado == 1) {
    dibujarPantalla_1();
  } else if (estado == 2) {
    dibujarPantalla_2();
  } else if (estado == 3) {
    dibujarPantalla_3();
  } else if (estado == 4) {
    dibujarPantalla_4();
  } else if (estado == 5) {
    dibujarPantalla_5();
  } else if (estado == 6) {
    dibujarPantalla_6();
  } else if (estado == 7) {
    dibujarPantalla_7();
  } else if (estado == 8) {
    dibujarPantalla_8();
  }
}


//Pantallas-------------------------------------------------------------------
void dibujarPantallaInicial() {
  fondo();
  castClasico(320, 400, 350, 350);
  logo(320, 110, 290, 290);
}

void dibujarPantalla_1() {
  fondo();
  cuadroTexto1();
  texto1();
  cabecitas1();
}

void dibujarPantalla_2() {
  fondo();
  cuadroDeTexto_2();
  KongStudios(100, 100);
}

void dibujarPantalla_3() {
  fondo();
  fondoDePersonajes();
  cuadroDeTexto_3();
}

void dibujarPantalla_4() {
  fondo();
  cuadroDeTexto_4();
  TwoDents(300, 300);
}

void dibujarPantalla_5() {
  fondo();
  cuadroDeTexto_5();
  elVerdoso(200, 400);
}

void dibujarPantalla_6() {
  fondo();
  laGuitarrista(460, 240);
  cuadroDeTexto_6();
}

void dibujarPantalla_7() {
  fondo();
  bigGuy(460, 240);
  cuadroDeTexto_7();
}

void dibujarPantalla_8() {
  finall();
  botonReiniciar();
}


//Funciones de reseteo de valores-------------------------------------------------------------------
void inicializar() {
  //Usado para contar las pantallas y controlar las transiciones de las mismas.
  estado = 0;
}

void definirValores() {
  //Ineficiente, si, pero establece valores a ciertas funciones (asi evito errores).
  ancho(50);
  alto(40);
}

//CONTADOR DE TIEMPO-------------------------------------------------------------------
void tiempo() {
  contador++;
  if ( contador>=60*10 ) {  //60*10 Alrededor de 10 segundos en cada diapositiva.
    if (estado < 8) {  //Para que "estado" no siga aumentando al llegar a la pantalla 8, es decir, la ultima pantalla.
      estado = estado + 1;
      contador = 0;
      reiniciarPorCadaPantallaNueva();
    }
  }
}


void reiniciarPorCadaPantallaNueva() {
  //Usado para establecer valores nuevos a las variables en cada pantalla. Mayormente se definen valores para las animaciones de crecimiento y movimiento.
  if (estado == 1) {
    posX = 320;
    posY = -60;
    definirValores();
  } else if (estado == 2) {
    posX = -60;
    posY = 400;
    definirValores();
  } else if (estado == 3) {
    definirValores();
  } else if (estado == 4) {
    posX = 180;
    posY = 400;
    definirValores();
  } else if (estado == 5) {
    posX = 180;
    posY = 400;
    definirValores();
  } else if (estado == 6) {
    posX = 180;
    posY = 400;
    definirValores();
  } else if (estado == 7) {
    posX = 180;
    posY = 400;
    definirValores();
  } else if (estado == 8) {
    posX = 0;
    posY = 0;
    definirValores();
  }
}

//EXTRAS-------------------------------------------------------------------

void centrarImagenes() {
  imageMode(CENTER);
}

void cargarImagenes() {
  //Anteriormente se invocaba dentro del void draw. Eso causaba algunos problemas...
  //Carga las imagenes.
  papelFondo = loadImage("fondo.jpg");
  castClasico = loadImage("cast.png");
  logo = loadImage("logo2.png");
  castHeads = loadImage("castHeads.png");
  castFondo = loadImage("castFondo.png");
  dibujarKong = loadImage("Kongis.jpg");
  vocalista = loadImage("2D.png");
  elLider = loadImage("murdoc.png");
  guitarrista = loadImage("noodles.png");
  russel = loadImage("rapa.png");
  fondoFinal = loadImage("ultimofondo.jpg");
}

//BOTON DEL REINICIAR (LIMITES)------------------------------------------------------------------------------------------------------------------

boolean mouseSobreRectangulo( float x_, float y_, float ancho_, float alto_  ) {
  //evalua la posible colision del mouse con la
  //superficie de una zona rectangular centrada en
  // x_ , y_
  if ( mouseX>x_-ancho_/2 && mouseX<x_+ancho_/2 &&
    mouseY>y_-alto_/2 && mouseY<y_+alto_/2 ) {
    return true;
  } else {
    return false;
  }
}

void reiniciarTodosLosValores(){
  //Accion que tomara el boton de reniciar.
  inicializar();
  definirValores();
  posX = 0;
  posY = 0;
  contador = 0;
}

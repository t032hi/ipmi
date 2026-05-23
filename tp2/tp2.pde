/*
Estudiante: Santillan Thiago Joaquin
Legajo: 127027/1
Comision: 3
Tema: Bandas musicales.
*/

//////////ACLARACION: Cada pantalla dura 10 segundos aprox/////////////////////////////////////////

void setup() {
  //Se establecen los valores iniciales, imagenes y fuentes.
  size(640, 480);
  cargarFuente();
  cargarImagenes();
  inicializar();
  definirValores();
}

void draw() {
  //Toda la diapositiva en si
  centrarImagenes();
  tiempo();
  diapositiva();
}

void mousePressed(){
  //Boton de reiniciar.
  if ( estado==8 ) {
    if(mouseSobreRectangulo(320, 240, 300, 100)){
      reiniciarTodosLosValores();
    }
  }
}

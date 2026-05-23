PImage papelFondo, logo, castClasico, castHeads, castFondo, dibujarKong, vocalista, elLider, guitarrista, russel, fondoFinal;

void fondo() {
  push();
  imageMode(CORNER);
  image(papelFondo, 0,0);
  pop();
}

void castClasico(float x_, float y_, float ancho_, float alto_ ) {
  image(castClasico, x_, y_, ancho_, alto_);
}

void logo(float x_, float y_, float ancho_, float alto_){
 image(logo, x_, y_, ancho_, alto_);
}

void cabezasSideBySide(float ancho_, float alto_){
  image(castHeads, posX, posY, ancho_, alto_);
}

void fondoDePersonajes(){
  image(castFondo, 320, 240, width, height);
}

void KongStudios(float ancho_, float alto_){
  image(dibujarKong, posX, posY, ancho_, alto_);
  animacionDeKong(20); //Aca se establece la velocidad de la animacion de esta imagen (pantalla 2).
}

void TwoDents(float ancho_, float alto_){
  image(vocalista, posX, posY, ancho_, alto_);
  vocalistaMoviendose(8);
}

void elVerdoso(float ancho_, float alto_){
  image(elLider, posX, posY, ancho_, alto_);
  liderMoviendose(8);
}

void laGuitarrista(float x_, float y_){
  image(guitarrista, x_, y_, tamX, tamY);
  animacionDeNoodles(10);
}

void bigGuy(float x_, float y_){
  image(russel, x_, y_, tamX, tamY);
  animacionDeRussel(10);
}

void finall(){
  image(fondoFinal, 320, 240, width, height);
}

PFont fuente;

void cargarFuente(){
  fuente = loadFont("SansComico.vlw");
  textFont(fuente);
}

float miniMap = 4.;
PShape personnage(float size){
  PShape p=createShape(GROUP);
  PShape s=createShape(SPHERE,size);
  s.setFill(color(0,255,0));
  s.setStroke(false);
  p.addChild(s);
  PShape dir = createShape(BOX, size/2., size, size);
  dir.translate(0,size+size/2.);
  dir.setFill(color(255,0,0));
  dir.setStroke(false);
  p.addChild(dir);
  return p;
}
void miniMap(float t,int place){
  push();
  lights();
  for (int j=0; j<labyrinthe[niveauZ].length; j++) {
    for (int i=0; i<labyrinthe[niveauZ][j].length; i++) {
      if (sides[niveauZ][j][i][4]==1) {
        if(labyrinthe[niveauZ][j][i]==' '){
          solMiniMap.setFill(color(192));
          pushMatrix();
          translate(place+i*t/miniMap, place+j*t/miniMap, 50);
          shape(solMiniMap);
          popMatrix();
        }else if(labyrinthe[niveauZ][j][i]=='#'){
          fill(i*25, j*25, 255-i*10+j*10);
          pushMatrix();
          translate(place+i*t/miniMap, place+j*t/miniMap, 50);
          box(t/miniMap, t/miniMap, 5);
          popMatrix();
        }
      }
    }
  }
  pop();
  /* Localisation du joueur sur la Mini-Map */
  push();
  fill(0, 255, 0); 
  float posXJoueur = posX;
  float posYJoueur = posY;
  float posZJoueur = 50;
  if(!animTourner){
    posXJoueur=posX-dirX*(anim/20.);
    posYJoueur=posY-dirY*(anim/20.);
    posZJoueur+=sin(PI*(abs(anim)/20.))*4.;
  }
  translate(place+posXJoueur*t/miniMap,place+posYJoueur*t/miniMap,posZJoueur);
  rotateZ(-dirX*PI/2.0);
  rotateZ(PI*((-dirY+1)/2));
  shape(personnage);
  pop();
  
  push();
  fill(255,0,0);
  translate(place+(mX-dX*(animMomie/20.))*t/miniMap,place+(mY-dY*(animMomie/20.))*t/miniMap,50+4*sin(PI*(animMomie/20.)));
  noStroke();
  if(ecartPersoMomie()){
    sphere(t/miniMap/2.);
  }
  pop();
  noLights();
}
void athPyramide(float taille){
  for(int i=0;i<4;i++){
    push();
    rotateZ(i*PI/2.);
    beginShape(TRIANGLE);
    fill(255);
    PImage textureATH;
    if(!insideLab(posX,posY,niveauZ)){textureATH = imgNiveau[5];}
    else{textureATH = imgNiveau[niveauZ];}
    texture(textureATH);
    noStroke();
    vertex(-taille/2.,-taille/2.,0,0,textureATH.height);
    vertex(taille/2.,-taille/2.,0,textureATH.width,textureATH.height);
    vertex(0,0,taille,textureATH.width/2.,0);
    endShape();
    pop();
  }
}

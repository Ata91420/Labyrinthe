PShape rouleau(int nbBandes, float taille, float noise,boolean corps) {
  PShape res = createShape(GROUP);
  float heightBande = taille/float(nbBandes);
  noiseSeed(3);
  
  for(int j = 0; j < nbBandes ; j ++) {
    int nbTour = 24; //+1
    float wTexture = textureMomie.width/float(nbTour);
    PShape s = createShape();
    s.beginShape(QUAD_STRIP);
    s.texture(textureMomie);
    float largeur;
    if(j>3*nbBandes/4&&corps){
      largeur=largeur(j,nbBandes,noise,15,35);
    }else{
      largeur=largeur(j,nbBandes,noise,20,55);
    }
    for (float i=-PI; i<=PI; i += PI/(nbTour/2)) {
      int u = round(map(i,-PI,PI,0,nbTour));
      s.vertex(largeur*cos(i), largeur*sin(i), 0,((u+j)%nbTour)*wTexture,textureMomie.height);
      s.vertex(largeur*cos(i), largeur*sin(i), heightBande,((u+j)%nbTour)*wTexture,0);
    }
    s.endShape();
    s.translate(0,0,j*heightBande);
    res.addChild(s);
  }
  
  for(int j = 0; j < nbBandes ; j ++) {
    int nbTour = 24; //+1
    float wTexture = textureMomie.width/float(nbTour);
    PShape s = createShape();
    s.beginShape(QUAD_STRIP);
    s.texture(textureMomie);
    s.tint(#8E8260);
    float largeur;
    float largeurSuiv;
    if(j>3*nbBandes/4&&corps){
      largeur=largeur(j,nbBandes,noise,10,30);
      largeurSuiv=largeur(j+1,nbBandes,noise,10,30);
    }else{
      largeur=largeur(j,nbBandes,noise,15,50);
      largeurSuiv=largeur(j+1,nbBandes,noise,15,50);
    }
    for (float i=-PI; i<=PI; i += PI/(nbTour/2)) {
      int u = round(map(i,-PI,PI,0,nbTour));
      s.vertex(largeur*cos(i), largeur*sin(i), 0,u*wTexture,textureMomie.height);
      s.vertex(largeurSuiv*cos(i), largeurSuiv*sin(i), heightBande,u*wTexture,0);
    }
    s.endShape();
    s.translate(0,0,j*heightBande);
    res.addChild(s);
  } 
  return res;
}
float largeur(float j,int nbBandes, float noise,int min,int max){
  float t = j * noise/float(nbBandes);
  return map(noise(t),0,1,min,max);
}
PShape momie() {

  PShape m = createShape(GROUP);
  PShape corps = rouleau(20,200,4.3,true);
  corps.rotateX(PI/2);
  m.addChild(corps);
  
  PShape bas = dosMomie();
  bas.translate(0,0,-165);
  bas.rotateX(PI/2);
  m.addChild(bas);
  
  PShape brasD =  rouleau(10,80,2.6,false);
  PShape coudeD = coudeMomie();
  brasD.scale(0.5,0.5,1);
  brasD.rotateY(-PI/14);
  brasD.translate(-55,-130,20);
  coudeD.translate(-55,-130,15);
  m.addChild(brasD);
  m.addChild(coudeD);
  
  PShape brasG = rouleau(10,80,2.3,false);
  PShape coudeG = coudeMomie();
  brasG.scale(0.5,0.5,1);
  brasG.rotateY(PI/14);
  brasG.translate(55,-130,20);
  coudeG.translate(55,-130,15);
  m.addChild(brasG);
  m.addChild(coudeG);
  
  PShape tete = teteMomie();
  tete.rotateX(PI/2);
  tete.translate(0,-150,0);
  m.addChild(tete);
  
  PShape oeilG = Oeil();
  PShape pupilleG = pupille();
  oeilG.translate(-40,-230,35);
  pupilleG.translate(-40,-230,36);
  m.addChild(pupilleG);
  m.addChild(oeilG);
  
  PShape oeilD = Oeil();
  PShape pupilleD = pupille();
  oeilD.rotate(PI);
  pupilleD.rotate(PI);
  oeilD.translate(40,-230,35);
  pupilleD.translate(40,-230,36);
  m.addChild(pupilleD);
  m.addChild(oeilD);
  
  m.scale(0.18,0.18,0.18);
  m.rotateX(-PI/2);
  m.setStroke(false);
  return m;
}

PShape teteMomie() {
  PShape res = createShape(GROUP);
  PShape bas = teteMomieBas();
  res.addChild(bas);
  PShape haut = teteMomieHaut();
  res.addChild(haut);
  PShape milieu = teteMomieMilieu();;
  res.addChild(milieu);
  return res;
}

PShape teteMomieBas() {
  PShape res = createShape();
  res.beginShape(QUAD_STRIP);
  res.texture(textureMomie);
  res.tint(#8E8260);
  float wTexture = textureMomie.width/24.;
  for (float i=-PI; i<=PI; i += PI/12) {
    int u = round(map(i,-PI,PI,0,24));
    res.vertex(10*cos(i), 10*sin(i), 27,u*wTexture,textureMomie.height);;
    res.vertex(35*cos(i), 35*sin(i), 53,u*wTexture,0);
  }
  res.endShape();
  return res;
}

PShape teteMomieHaut() {
  PShape res = createShape();
  res.beginShape(QUAD_STRIP);
  res.tint(#8E8260);
  res.texture(textureMomie);
  float wTexture = textureMomie.width/24.;
  for (float i=-PI; i<=PI; i += PI/12) {
      int u = round(map(i,-PI,PI,0,24));
    res.vertex(10*cos(i), 10*sin(i), 113,u*wTexture,0);
    res.vertex(35*cos(i), 35*sin(i), 85,u*wTexture,textureMomie.height);;
    
  }
  res.endShape();
  return res;
}

PShape teteMomieMilieu() {
  PShape res = createShape();
  res.beginShape(QUAD_STRIP);
  float wTexture = textureMomie.width/24.;
  res.texture(textureMomie);
  res.tint(#8E8260);
    for (float i=-PI; i<=PI; i += PI/12) {
      int u = round(map(i,-PI,PI,0,24));
      res.vertex(35*cos(i), 35*sin(i), 53,u*wTexture,0);
      res.vertex(35*cos(i), 35*sin(i), 85,u*wTexture,textureMomie.height);
  }
  res.endShape();
  return res;
}


PShape Oeil() {
 PShape res = createShape();
 res.beginShape();
 res.vertex(0,0);
 res.fill(255);
 for (float i = 0; i < 30 ; i ++) {
   res.bezierVertex(0,0,i,(i/2),40,0);
 }
 res.vertex(0,0);
 for (float i = 0; i < 30 ; i ++) {
   res.bezierVertex(0,0,i,-i/2,40,0);
 }
 res.endShape();
 return res;
}

PShape pupille()  {
 PShape pupille = createShape(ELLIPSE, 27.5, 0, 5, 5);
 pupille.setFill(color(0)); 
 pupille.setStroke(false); 
 return pupille;
}

PShape dosMomie() {
  PShape res = createShape();
  res.beginShape(QUAD_STRIP);
  res.tint(#8E8260);
  float wTexture = textureMomie.width/24.;
  res.texture(textureMomie);
  for (float i=-PI; i<=PI; i += PI/24) {
    int u = round(map(i,-PI,PI,0,24));
    res.vertex(40*cos(i), 40*sin(i), 175,u*wTexture,textureMomie.height);
    res.vertex(25*cos(i), 25*sin(i), 50,u*wTexture,0);
  
  }
  res.endShape();
  return res;
}

PShape coudeMomie() {
  PShape res = createShape(SPHERE,22);
  res.setFill(color(#8E8260));
  res.setTexture(textureMomie);
  return res;
}

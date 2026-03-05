PShape pyramide(){
  PShape p=createShape(GROUP);
  for(int i=0;i<NOMBRE_LAB;i++){
    PShape lab = labyrinthe(LAB_SIZE-2*i);
    lab.translate(0,0,2*i*TAILLE);
    p.addChild(lab);
  }
  for(int i = NOMBRE_LAB; i<NOMBRE_LAB+3;i++){
    PShape etage = etagePente(LAB_SIZE-2*i);
    etage.translate(0,0,2*i*TAILLE+TAILLE/2.);
    p.addChild(etage);
  }
  for(int i = NOMBRE_LAB+3; i<=LAB_SIZE/2;i++){
    PShape etage = etagePente(LAB_SIZE-2*i);
    etage.setTexture(null);
    etage.setFill(#FFCA36);
    etage.translate(0,0,2*i*TAILLE+TAILLE/2.);
    p.addChild(etage);
  }
  PShape cone = cone(TAILLE);
  cone.translate(0,0,2*((LAB_SIZE+1)/2)*TAILLE);
  cone.setFill(#FFCA36);
  p.addChild(cone);
  return p;
}

PShape cone(float t){
  PShape s = createShape(GROUP);
  for(int i =0;i<4;i++){
    PShape p = createShape();
    p.beginShape(TRIANGLE);
    p.noStroke();
    p.vertex(-t/2.,t/2.,0,0,textureExterieur.height);
    p.vertex(t/2.,t/2.,0,textureExterieur.width,textureExterieur.height);
    p.vertex(0,0,t,0,0);
    p.endShape();
    p.rotateZ(i*PI/2.);
    s.addChild(p);
  }
  s.translate(LAB_SIZE*TAILLE/2.,LAB_SIZE*TAILLE/2.);
  return s;
}

PShape labyrinthe(int size){
  char laby [][] = new char[size][size];
  char sidesLab [][][] = new char[size][size][5];
  int todig = 0;
  for(int j=0; j<size ; j++) {
    for(int i=0; i<size; i++) {
      for(int k =0; k<5; k++){sidesLab[j][i][k] = 0;}
      if(j%2==1 && i%2==1) {
        laby[j][i] = '.';
        todig ++;
      }else{laby[j][i] = '#';}
    }
  }
  int gx =1;
  int gy = 1;
  while (todig>0 ) {
    int oldgx = gx;
    int oldgy = gy;
    int alea = floor(random(0,4)); // selon un tirage aleatoire
    if      (alea==0 && gx>1)          gx -= 2; // le fantome va a gauche
    else if (alea==1 && gy>1)          gy -= 2; // le fantome va en haut
    else if (alea==2 && gx<size-2) gx += 2; // .. va a droite
    else if (alea==3 && gy<size-2) gy += 2; // .. va en bas
    if (laby[gy][gx] == '.') {
      todig--;
      laby[gy][gx] = ' ';
      laby[(gy+oldgy)/2][(gx+oldgx)/2] = ' ';
    }
  }
  laby[0][1]= ' '; 
  laby[size-2][size-1] = ' ';
  for (int j=1; j<size-1; j++) {
    for (int i=1; i<size-1; i++) {
      if (laby[j][i]==' ') {
        if (laby[j-1][i]=='#' && laby[j+1][i]==' ' &&
          laby[j][i-1]=='#' && laby[j][i+1]=='#')
          sidesLab[j-1][i][0] = 1;
        if (laby[j-1][i]==' ' && laby[j+1][i]=='#' &&
          laby[j][i-1]=='#' && laby[j][i+1]=='#')
          sidesLab[j+1][i][3] = 1;
        if (laby[j-1][i]=='#' && laby[j+1][i]=='#' &&
          laby[j][i-1]==' ' && laby[j][i+1]=='#')
          sidesLab[j][i+1][1] = 1;
        if (laby[j-1][i]=='#' && laby[j+1][i]=='#' &&
          laby[j][i-1]=='#' && laby[j][i+1]==' ')
          sidesLab[j][i-1][2] = 1;
      }
    }
  }
  int begin = (LAB_SIZE-size)/2;
  char labySize [][] = new char[LAB_SIZE][LAB_SIZE];
  char sidesSize [][][] = new char[LAB_SIZE][LAB_SIZE][5];
  
  for (int j=0; j<LAB_SIZE; j++) {
    for (int i=0; i<LAB_SIZE; i++) {
      if(i<begin||j<begin||i>LAB_SIZE-begin-1||j>LAB_SIZE-begin-1){
        labySize[j][i]='-';
        sidesSize[j][i]= new char[5];
      }else{
        labySize[j][i]= laby[j-begin][i-begin];
        sidesSize[j][i]= sidesLab[j-begin][i-begin];
      }
    }
  }
  labyrinthe[begin] = labySize;
  sides[begin] = sidesSize;
  for (int j=0; j<LAB_SIZE; j++) {
    for (int i=0; i<LAB_SIZE; i++) {
      print(labyrinthe[begin][j][i]);
    }
    println("");
  }
  PShape s=createShape(GROUP);
  for (int i = 0; i<LAB_SIZE; i++) {
    for (int j = 0; j<LAB_SIZE; j++) {
      push();
      PShape elt = createShape(GROUP);
      if(labyrinthe[begin][j][i]=='#'){
        elt.addChild(cube(TAILLE,j,i,labyrinthe[begin],sides[begin],begin));
      }else if(labyrinthe[begin][j][i]==' '){
        PShape sol = sol(TAILLE,true);
        sol.translate(0, 0, -TAILLE/2.0);
        elt.addChild(sol);
        PShape plafond = sol(TAILLE,true);
        plafond.translate(0, 0, TAILLE+TAILLE/2.);
        elt.addChild(plafond);
      }
      if(i==LAB_SIZE-begin-1&&j==LAB_SIZE-begin-2){
        elt.addChild(ascenseur(TAILLE));
      }
      if(j==begin&&i==begin+1&&size<LAB_SIZE){
        PShape ascenseur = ascenseur(TAILLE);
        ascenseur.rotateZ(-PI/2.);
        elt.addChild(ascenseur);
      }
      elt.translate(i*TAILLE+TAILLE/2.0, j*TAILLE+TAILLE/2.0);
      s.addChild(elt);
      pop();
    }
  }
  s.addChild(etagePente(size));
  s.translate(0,0,TAILLE/2.);
  return s;
}

PShape etagePente(int size){
  PShape s= createShape(GROUP);
  int begin = (LAB_SIZE-size)/2;
  for(int i =0;i<4;i++){
    PShape lignePente = createShape(GROUP);
    for(int j=0;j<size;j++){
      if(j!=1||i!=0||size<LAB_SIZE){
        PShape pente=surfacePente(TAILLE);
        pente.translate(TAILLE*(j+begin+1/2.),(begin-1)*TAILLE,-TAILLE/2.);
        lignePente.addChild(pente);
      }else{
        PShape cPente1 = cotePente(TAILLE);
        cPente1.translate(TAILLE*(j+begin+1/2.),(begin-1)*TAILLE,-TAILLE/2.);
        lignePente.addChild(cPente1);
        PShape cPente2 = cotePente(TAILLE);
        cPente2.translate(TAILLE*(j+begin-1/2.),(begin-1)*TAILLE,-TAILLE/2.);
        lignePente.addChild(cPente2);
      }
    }  
    PShape coin = coin(TAILLE);
    coin.translate(TAILLE*(begin-1),(begin-1)*TAILLE,-TAILLE/2.);
    lignePente.addChild(coin);
    lignePente.translate(-LAB_SIZE*TAILLE/2.,-LAB_SIZE*TAILLE/2.);
    lignePente.rotateZ(i*PI/2.);
    lignePente.translate(LAB_SIZE*TAILLE/2.,LAB_SIZE*TAILLE/2.);
    s.addChild(lignePente);
  }
  return s;
}
PShape surfacePente(float t){
  PShape s = createShape(GROUP);
  PShape pente = createShape();
  pente.beginShape(QUAD);
  pente.noStroke();
  pente.texture(textureExterieur);
  pente.vertex(t/2.,t,2*t,textureExterieur.width,0);
  pente.vertex(t/2.,0,0,textureExterieur.width,textureExterieur.height);
  pente.vertex(-t/2.,0,0,0,textureExterieur.height);
  pente.vertex(-t/2.,t,2*t,0,0);
  pente.endShape();
  s.addChild(pente);

  return s;
}

PShape cotePente(float t){
 PShape cote = createShape();
  cote.beginShape(TRIANGLE);
  cote.texture(textureExterieur);
  cote.noStroke();
  cote.vertex(t/2,t,0,textureExterieur.width,textureExterieur.height);
  cote.vertex(t/2,t,2*t,textureExterieur.width,0);
  cote.vertex(t/2,0,0,0,textureExterieur.height);
  cote.endShape(); 
  return cote;
}

PShape coin(float t){
  PShape s = createShape(GROUP);
  PShape r1 = createShape();
  r1.beginShape(TRIANGLE);
  r1.texture(textureExterieur);
  r1.vertex(0,0,0,0,textureExterieur.height);
  r1.vertex(t,0,0,textureExterieur.width,textureExterieur.height);
  r1.vertex(t,t,2*t,0,0);
  r1.endShape();
  s.addChild(r1);
  PShape r2 = createShape();
  r2.beginShape(TRIANGLE);
  r2.texture(textureExterieur);
  r2.vertex(0,0,0,0,textureExterieur.height);
  r2.vertex(0,t,0,textureExterieur.width,textureExterieur.height);
  r2.vertex(t,t,2*t,0,0);
  r2.endShape();
  s.addChild(r2);
  s.setStroke(false);
  return s;
}

PShape sol(float t, boolean sol) {
  /* boolean niveau : si le sol placé est un sol ou un plafond (true), ou false (pour la miniMap) */
  PShape s = createShape();
  s.beginShape(QUADS);
  if(sol){
    s.texture(textureSol);
    s.noStroke();
  }
  s.vertex(-t/2., -t/2., 0, 0, 0);
  s.vertex(-t/2., t/2., 0, 0, textureSol.height);
  s.vertex(t/2., t/2., 0, textureSol.width, textureSol.height);
  s.vertex(t/2., -t/2., 0, textureSol.width, 0);
  s.endShape();
  return s;
}
PShape ascenseur(float t){
  PShape s=createShape(GROUP);
  s.addChild(mur2T(t));
  return s;
}
PShape mur2T(float t){
  PShape s = createShape(GROUP);
  for(int i = 0; i<2;i++){
    PShape mur = createShape();
    mur.beginShape(QUADS);
    mur.noStroke();
    mur.texture(textureAscenseur);
    mur.setFill(color(0,255,0));
    mur.vertex(t/2., t/2., i*t+t/2.,textureAscenseur.width,(1-i)*textureAscenseur.height/2.);
    mur.vertex(t/2., -t/2., i*t+t/2.,0,(1-i)*textureAscenseur.height/2.);
    mur.vertex(t/2., -t/2., i*t+-t/2.,0,(2-i)*textureAscenseur.height/2.);
    mur.vertex(t/2, t/2, i*t+-t/2.,textureAscenseur.width,(2-i)*textureAscenseur.height/2.);
    mur.endShape();
    s.addChild(mur);
  }
  return s;
}
PShape cube(float t, int j, int i, char[][]lab, char[][][]sides, int niveau) {
  PShape r = createShape(GROUP);
  for(int k = 0; k<2;k++){
    PShape s = createShape(GROUP);
    if (i==0||lab[j][i-1]!='#') {
      PShape murOuest = createShape();
      murOuest.beginShape(QUADS);
      murOuest.noStroke();
      murOuest.texture(texture);
      if(sides[j][i][1]==1){murOuest.tint(0, 0, 255);}
      murOuest.vertex(-t/2., t/2., t/2.,textureAscenseur.width,(1-k)*textureAscenseur.height/2.);
      murOuest.vertex(-t/2., -t/2., t/2.,0,(1-k)*textureAscenseur.height/2.);
      murOuest.vertex(-t/2., -t/2., -t/2.,0,(2-k)*textureAscenseur.height/2.);
      murOuest.vertex(-t/2., t/2., -t/2.,texture.width,(2-k)*textureAscenseur.height/2.);
      murOuest.endShape();
      s.addChild(murOuest);
    }
    if (j==0||lab[j-1][i]!='#') {
      PShape murNord = createShape();
      murNord.beginShape(QUADS);
      murNord.noStroke();
      murNord.texture(texture);
      if(sides[j][i][3]==1){murNord.tint(255, 0, 0);}
      murNord.vertex( t/2., -t/2., t/2.,texture.width,(1-k)*textureAscenseur.height/2.);
      murNord.vertex(-t/2., -t/2., t/2.,0,(1-k)*textureAscenseur.height/2.);
      murNord.vertex(-t/2., -t/2., -t/2.,0,(2-k)*textureAscenseur.height/2.);
      murNord.vertex( t/2., -t/2., -t/2.,texture.width,(2-k)*textureAscenseur.height/2.);
      murNord.endShape();
      s.addChild(murNord);
    }
    if (j==LAB_SIZE-niveau-1||lab[j+1][i]!='#') {
      PShape murSud = createShape();
      murSud.beginShape(QUADS);
      murSud.noStroke();
      murSud.texture(texture);
      if(sides[j][i][0]==1){murSud.tint(0, 255, 0);}
      murSud.vertex( t/2., t/2., t/2.,texture.width,(1-k)*textureAscenseur.height/2.);
      murSud.vertex(-t/2., t/2., t/2.,0,(1-k)*textureAscenseur.height/2.);
      murSud.vertex(-t/2., t/2., -t/2.,0,(2-k)*textureAscenseur.height/2.);
      murSud.vertex( t/2., t/2., -t/2.,texture.width,(2-k)*textureAscenseur.height/2.);
      murSud.endShape();
      s.addChild(murSud);
    }
    if (i==LAB_SIZE-niveau-1||lab[j][i+1]!='#') {
      PShape murEst = createShape();
      murEst.beginShape(QUADS);
      murEst.noStroke();
      murEst.texture(texture);
      if(sides[j][i][2]==1){murEst.tint(255, 255, 0);}
      murEst.vertex(t/2., t/2., t/2.,texture.width,(1-k)*textureAscenseur.height/2.);
      murEst.vertex(t/2., -t/2., t/2.,0,(1-k)*textureAscenseur.height/2.);
      murEst.vertex(t/2., -t/2., -t/2.,0,(2-k)*textureAscenseur.height/2.);
      murEst.vertex(t/2, t/2, -t/2.,texture.width,(2-k)*textureAscenseur.height/2.);
      murEst.endShape();
      s.addChild(murEst);
    }
    s.translate(0,0,k*t);
    r.addChild(s);
  }
  return r;
}

/* tableau 3d contenant tous les labyrinthes,
 * sides 4D qui contient les sides de tous les labyrinthes,
 * et LAB_SIZE qui correspond a la taille du premier labyrinthe */
int LAB_SIZE = 21;
char labyrinthe [][][];
char sides [][][][];

/* Textures */
PImage texture;
PImage textureExterieur;
PImage textureSol;
PImage textureAscenseur;
PImage textureDesert;
PImage textureEau;
PImage textureMomie;
PFont font;
PImage[] imgNiveau;

/* Construction de la pyramide, TAILLE : taille des murs et sols */
int NOMBRE_LAB = 5;
float TAILLE = 1000/float(LAB_SIZE);
PShape pyr;

/* infos sur les coordonnées du joueur */
int posX=2;
int posY=-14;
int niveauZ=0;
int dirX=0;
int dirY=1;

/* MiniMap */
PShape solMiniMap;
PShape personnage;

/* Desert */
PShape desert;

/* Momie & coordonées de la momie*/
PShape momie;
int mX=LAB_SIZE-niveauZ-1;
int mY=LAB_SIZE-niveauZ-2;
int dX=0;
int dY=1;
int ecartMomiePerso = 4;

/* bateau */
PShape bateau;
float posXBateau=-5.85*TAILLE;
float vitesseBateau = 90.;

int frame = 60;

String minuteur(){
  int seconde = frameCount/frame;
  int minute = seconde/60;
  seconde = seconde-minute*60;
  return ((minute>0)?minute+"m ":"")+seconde+"s";
}

void setup() {
  frameRate(frame);
  randomSeed(2);
  fullScreen(P3D);
  font = createFont("easvhs.ttf",30,true);
  textFont(font);
  textMode(SHAPE);
  textureDesert = loadImage("Textures/sable.png");
  textureMomie = loadImage("Textures/bandeMomie.png");
  textureEau = loadImage("Textures/eau.png");
  texture = loadImage("Textures/stones.png");
  textureExterieur = loadImage("Textures/stonesExterieur.jpg");
  textureSol = loadImage("Textures/sol.jpg");
  textureAscenseur= loadImage("Textures/ascenseur.png");
  imgNiveau = new PImage[6];
  for (int i = 0; i<5; i++) {
    imgNiveau[i]=loadImage("Textures/niveau"+i+".png");
  }
  imgNiveau[5]=loadImage("Textures/exterieur.png");

  labyrinthe = new char[NOMBRE_LAB][LAB_SIZE][LAB_SIZE];
  sides = new char[NOMBRE_LAB][LAB_SIZE][LAB_SIZE][5];

  float sizeMiniMap = 1000/float(LAB_SIZE)/miniMap;
  solMiniMap = sol(sizeMiniMap, false);
  personnage=personnage(sizeMiniMap/2.);
  
  bateau = loadShape("3D/EgyptianBoat.obj");
  bateau.scale(75,75,75);
  bateau.rotateX(PI/2.);
  
  pyr = pyramide();
  momie = momie();
  desert = desert(22,15);
  desert.translate(0,-50);
  desert.rotateZ(PI);
  desert.scale(3,3);
}



void draw() {

  if (anim>0){anim--;}
  else if(anim<0){anim++;}
  else{animTourner=false;}
  if(animMomie>0){animMomie--;}
  update();
  
  float posZBateau;
  if(gagner){posZBateau=20+40*sin(frameCount/30.);}
  else{posZBateau=-5+5*sin(frameCount/30.);}
  float posYBateau = 830*cos(frameCount/vitesseBateau)+180;
  
  background(#bed5ff);
  /* ATH */
  if (!gagner) {
    camera(width/2.0, height/2.0, (height/2.0) / tan(PI*30.0 / 180.0), width/2.0, height/2.0, 0, 0, 1, 0);
    perspective();
    push();
    translate(50, 25);
    miniMap(TAILLE, 50);
    pop();
    push();
    ambientLight(88, 98, 135);
    directionalLight(255, 240, 200, 0, 1, -1);
    float tPyramide=250;
    translate(tPyramide/2.+180, height-tPyramide/2.-150);
    rotateX(PI/2.);
    translate(0, 0, -tPyramide/2.);
    rotateZ(frameCount/80.);
    athPyramide(tPyramide);
    noLights();
    pop();
    int tsize=40;
    textSize(tsize);
    textAlign(RIGHT,TOP);
    fill(255,255,0);
    text((int)frameRate+"fps",width-30,30);
    text(minuteur(),width-30,30+(tsize+30));
    if(posX==LAB_SIZE-niveauZ-1&&posY==LAB_SIZE-niveauZ-2){
      String txt;
      if(niveauZ<NOMBRE_LAB-1){txt="Appuyez sur ESPACE pour passer au niveau suivant !";}
      else{txt="Appuyez sur ESPACE pour vous echapper !";}
      textAlign(CENTER);
      text(txt,width/2.,height/3.);
    }
  }

  /* Initialisation de la camera */
  float cameraZ = (height/2.0) / tan(PI/3.0/2.0);
  perspective(PI/2., float(width)/float(height), 1, cameraZ*5);
  float posLightX, posLightY;
  float posCamX, posCamY,posCamZ,dirCamX,dirCamY,dirCamZ;
  if(gagner){
      posCamX=posXBateau;
      posCamY=posYBateau;
      posCamZ =80+posZBateau;
      dirCamX = posXBateau+1;
      dirCamY = posYBateau+sin(frameCount/vitesseBateau);//*sin(frameCount/120.)
      dirCamZ=posCamZ;
      posLightX = posXBateau;
      posLightY = posYBateau;
  }
  else if(!animTourner) {
    float posAnimX=posX-dirX*(anim/20.);
    float posAnimY=posY-dirY*(anim/20.);
    posCamX=TAILLE*posAnimX+TAILLE/2;
    posCamY=TAILLE*posAnimY+TAILLE/2;
    posCamZ =2*sin(-PI*(anim/10.))+niveauZ*2*TAILLE+TAILLE;
    dirCamX = TAILLE*(posAnimX+dirX)+TAILLE/2;
    dirCamY = TAILLE*(posAnimY+dirY)+TAILLE/2;
    dirCamZ=niveauZ*2*TAILLE+TAILLE;
    posLightX = TAILLE*posAnimX+TAILLE/2;
    posLightY = TAILLE*posAnimY+TAILLE/2;
    }
    else{
    float dirAnimX = (odirX*anim+dirX*(20-anim))/20.0;
    float dirAnimY = (odirY*anim+dirY*(20-anim))/20.0;
    posCamX=posX*TAILLE+TAILLE/2;
    posCamY=posY*TAILLE+TAILLE/2;
    posCamZ =niveauZ*TAILLE*2+TAILLE;
    dirCamX = (posX+dirAnimX)*TAILLE+TAILLE/2;
    dirCamY = (posY+dirAnimY)*TAILLE+TAILLE/2;
    dirCamZ=niveauZ*TAILLE*2+TAILLE;
    posLightX = posX*TAILLE+TAILLE/2;
    posLightY = posY*TAILLE+TAILLE/2;
  }
  camera(posCamX, posCamY,posCamZ,dirCamX,dirCamY,dirCamZ,0, 0, -1);

  if(insideLab(posX, posY, niveauZ)) {
    lightFalloff(0.0, 0.01, 0.0001);
    if(ecartPersoMomie()){
      pointLight(abs(sin(frameCount/25.))*255, 0, 0, posLightX, posLightY, niveauZ*TAILLE*2+TAILLE+10);
    }else{
      pointLight(255, 255, 255, posLightX, posLightY, niveauZ*TAILLE*2+TAILLE+10);
    }
    pointLight(0, abs(cos(frameCount/25.))*127, 0, (LAB_SIZE-niveauZ-1-1/2.)*TAILLE+TAILLE/2., (LAB_SIZE-niveauZ-2)*TAILLE+TAILLE/2., niveauZ*2*TAILLE+TAILLE);
    pointLight(cos(sin(frameCount/25.))*127, 0, 0, (mX-dX*(animMomie/20.))*TAILLE+TAILLE/2, (mY-dY*(animMomie/20.))*TAILLE+TAILLE/2,niveauZ*TAILLE*2+TAILLE);
  }
  else{
    ambientLight(108, 118, 155);
    directionalLight(255, 240, 200, -0.15, 0.9, -1);
  }
  
  shape(pyr);
  shape(desert);

  
  /* Bateau */
  push();
  translate(posXBateau,posYBateau,posZBateau);
  rotateZ(PI);
  rotateX(-sin(frameCount/30.)*PI/15.);
  shape(bateau);
  pop();
  
  /* Momie */
  push();
  translate((mX-dX*(animMomie/20.))*TAILLE+TAILLE/2, (mY-dY*(animMomie/20.))*TAILLE+TAILLE/2, -2*cos(PI*(animMomie/10.))+niveauZ*TAILLE*2+TAILLE/2.5);
  rotateZ(-dX*PI/2.0);
  rotateZ(PI*((-dY+1)/2));
  shape(momie);
  pop();
  
}

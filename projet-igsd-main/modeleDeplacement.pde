/* deplacement Joueur */
boolean animTourner = false;
int anim = 0;
int odirX = 0;
int odirY = 1;
boolean gagner = false;
void keyPressed() {
  deplacement(keyCode);
}
boolean insideLab(int x, int y,int z) {
  return z<=x&&x<(LAB_SIZE-z)&&z<=y&&y<(LAB_SIZE-z);
}
void deplacement(int direction) {
  //if(gagner){return ;}
  int caseXDevant=posX+dirX;
  int caseYDevant=posY+dirY;
  int caseXDerriere=posX-dirX;
  int caseYDerriere=posY-dirY;
  if (!gagner&&(anim==0||!animTourner)&&direction==38&&(!insideLab(caseXDevant, caseYDevant,niveauZ)||labyrinthe[niveauZ][caseYDevant][caseXDevant]!='#')) {
    if(posY==LAB_SIZE-niveauZ-2&&posX==LAB_SIZE-niveauZ-1&&dirX==1){return;}
    if(posY==niveauZ&&posX==niveauZ+1&&niveauZ>0&&dirY==-1){return;}
    if(niveauZ==0&&((caseXDevant!=1&&caseXDevant>=-1&&caseXDevant<=21&&(caseYDevant==-1||caseYDevant==21))||(caseYDevant!=1&&caseYDevant>=-1&&caseYDevant<=21&&(caseXDevant==-1||caseXDevant==21)))){return;}
    posY+=dirY;
    posX+=dirX;
    anim=20;
    animTourner=false;
    deplaceMomie();
  }
  if (!gagner&&(anim==0||!animTourner)&&direction==40&&(!insideLab(caseXDerriere, caseYDerriere,niveauZ)||labyrinthe[niveauZ][caseYDerriere][caseXDerriere]!='#')) {
    if(posY==LAB_SIZE-niveauZ-2&&posX==LAB_SIZE-niveauZ-1&&dirX==-1){return;}
    if(posY==niveauZ&&posX==niveauZ+1&&niveauZ>0&&dirY==1){return;}
    if(niveauZ==0&&((caseXDerriere!=1&&caseXDerriere>=-1&&caseXDerriere<=21&&(caseYDerriere==-1||caseYDerriere==21))||(caseYDerriere!=1&&caseYDerriere>=-1&&caseYDerriere<=21&&(caseXDerriere==-1||caseXDerriere==21)))){return;}
    posY-=dirY;
    posX-=dirX;
    anim=-20;
    animTourner=false;
    deplaceMomie();
  }
  if ((!animTourner||anim==0)&&direction==39) {
    odirX = dirX;
    odirY = dirY;
    anim = 20;
    int tmp = dirX;
    dirX=-dirY;
    dirY=tmp;
    animTourner=true;
  }
  if ((!animTourner||anim==0)&&direction==37) {
    odirX = dirX;
    odirY = dirY;
    anim = 20;
    int tmp = dirX;
    dirX=dirY;
    dirY=-tmp;
    animTourner=true;
  }
  if(direction==32&&posY==LAB_SIZE-niveauZ-2&&posX==LAB_SIZE-niveauZ-1){
    if(niveauZ<NOMBRE_LAB-1){
      niveauZ++;
      posX = niveauZ+1;
      posY = niveauZ;
      animTourner=false;
      anim = -20;
      dirX=0;
      dirY=1;
      mX=LAB_SIZE-niveauZ-1;
      mY=LAB_SIZE-niveauZ-2;
    }else{
     niveauZ=0;
     posX=-5;
     dY=0;
     dX=-1;
     gagner=true;
    }
  }
  if(direction==16&&niveauZ>0&&posX==niveauZ+1&&posY==niveauZ){
    niveauZ--;
    posX = LAB_SIZE-niveauZ-2;
    posY = LAB_SIZE-niveauZ-2;
    animTourner=false;
    anim = -20;
    dirX=1;
    dirY=0;
    mX=niveauZ+1;
    mY=niveauZ;
  }
  
  updateCaseVisite();
}

void updateCaseVisite(){
  if(insideLab(posY,posX,niveauZ)){
    sides[niveauZ][posY][posX][4]=1;
  }if(insideLab(posY-1*abs(dirX),posX-1*abs(dirY),niveauZ)){
    sides[niveauZ][posY-1*abs(dirX)][posX-1*abs(dirY)][4]=1;
  }if(insideLab(posY+1*abs(dirX),posX+1*abs(dirY),niveauZ)){
    sides[niveauZ][posY+1*abs(dirX)][posX+1*abs(dirY)][4]=1;
  }
  if(insideLab(posY+dirY,posX+dirX,niveauZ)){
    sides[niveauZ][posY+dirY][posX+dirX][4]=1;
  }if(insideLab(posY-1*abs(dirX)+dirY,posX-1*abs(dirY)+dirX,niveauZ)){
    sides[niveauZ][posY-1*abs(dirX)+dirY][posX-1*abs(dirY)+dirX][4]=1;
  }if(insideLab(posY+1*abs(dirX)+dirY,posX+1*abs(dirY)+dirX,niveauZ)){
    sides[niveauZ][posY+1*abs(dirX)+dirY][posX+1*abs(dirY)+dirX][4]=1;
  }
}

int animMomie = 0;
void deplaceMomie(){
  int chanceSuppAvancer=1;
  if(!insideLab(mX+dX,mY+dY,niveauZ)){
    dY=-dY;
    dX=-dX;
  }
  int [] dirMomie = new int[3+chanceSuppAvancer];
  int nb=0;
  if(insideLab(mX-dY,mY+dX,niveauZ)&&labyrinthe[niveauZ][mY+dX][mX-dY]==' '){ //g
    dirMomie[nb++]=0;
  }
  if(insideLab(mX+dY,mY-dX,niveauZ)&&labyrinthe[niveauZ][mY-dX][mX+dY]==' '){//d
    dirMomie[nb++]=1;
  }
  if(insideLab(mX+dX,mY+dY,niveauZ)&&labyrinthe[niveauZ][mY+dY][mX+dX]==' '){
    for(int i =0;i<1+chanceSuppAvancer;i++){
      dirMomie[nb++]=2;
    }
  }
  if(nb==0){
    dY=-dY;
    dX=-dX;
    return;
  }
  deplaceMomie(dirMomie[(int)random(0,nb)]);
}
void deplaceMomie(int dir){
  if(dir==2){
    mX+=dX;
    mY+=dY;
    animMomie=20;
  }
  if(dir==0){
    int tmp = dX;
    dX=-dY;
    dY=tmp;
    mX+=dX;
    mY+=dY;
    animMomie=20;
  }
  if(dir==1){
    int tmp = dY;
    dY=-dX;
    dX=tmp;
    mX+=dX;
    mY+=dY;
    animMomie=20;
  }
}    
boolean gameOver(){
  return (abs(posX-mX)+abs(posY-mY)<2&&(dirY==-dY)&&(dirX==-dX)&&(anim==0))||abs(posX-mX)+abs(posY-mY)==0;
}
void update(){
  if(gameOver()){
    posX=niveauZ+1;
    posY=niveauZ;
    dirX=0;
    dirY=1;
    anim=-20;
  }
}

boolean ecartPersoMomie(){
  return abs(posX-mX)+abs(posY-mY)<ecartMomiePerso;
}

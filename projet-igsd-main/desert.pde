PShape desert(int gridI,int gridJ){
  PShape r = createShape(GROUP);
  int hfact = 85;
  float noiseTR=0;
  for(int i =-gridI/2; i<gridI/2;i++){
    for(int j=-gridJ/2;j<gridJ/2;j++){
      PShape s = createShape();
      s.beginShape();
      if(0<i&&i<3){
        s.texture(textureEau);
      }
      else{
        s.texture(textureDesert);
        s.fill(#F5EAB2);
      }
      if(noise(i/10.,j/10.)>noiseTR){noiseTR= noise(i/10.,j/10.);}
      s.vertex(0, 0, hfact*noise(i/10.,j/10.), 0, 0);
      s.vertex(0, TAILLE, hfact*noise(i/10.,(j+1)/10.), 0, textureDesert.height);
      s.vertex(TAILLE, TAILLE, hfact*noise((i+1)/10.,(j+1)/10.), textureDesert.width, textureDesert.height);
      s.vertex(TAILLE, 0, hfact*noise((i+1)/10.,j/10.), textureDesert.width, 0);
      s.endShape();
      s.translate(i*TAILLE,j*TAILLE);
      r.addChild(s);
    }
  }
  r.setStroke(false);
  r.translate(0,0,-hfact*noiseTR);

  return r;
}

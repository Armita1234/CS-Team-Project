float zoomInX(float input) { //Converts x-values from zoomed out to zoomed in views, used in drawMeBig
  if (openStore == null) {
    println("Tried to perform zoomInX without an openStore");
    return 0;
  }
  else
    return 4*(input-openStore.x)+20;
  
}


float zoomInY(float input) { //Same thing for y-values, also used in drawMeBig
  if (openStore == null) {
    println("Tried to perform zoomInY without an openStore");
    return 0;
  }
  
  else
    return 4*(input-openStore.y)+10;
  
}



float wooshInX(float input) {   //Similar things used for drawing things in the create product screen using drawMeMedium
  if (openStore == null) {
    println("Tried to perform wooshInX without an openStore");
    return 0;
  }
  
  else
    return 2.5*(input-openStore.x)+540;
  
}



float wooshInY(float input) {
  if (openStore == null) {
    println("Tried to perform wooshInY without an openStore");
    return 0;
  }
  
  else
    return 2.5*(input-openStore.y)+120;
  
}


/*
color switchColor(color c) {
  float r = red(c);
  float b = blue(c);
  float g = green(c);
  
  float[] rgbDiff = {0, 0, 0};
  int ind = 0;
  
  for (int i = 0; i < 20; i++) {
    ind = int(round(random(-0.4, 2.4)));
    rgbDiff[ind]++;
  }
  
  
  int addOrSub = 0;
  while (addOrSub == 0)
    addOrSub = round(random(-1,1));
  r += addOrSub*rgbDiff[0];
  
  addOrSub = 0;
  while (addOrSub == 0)
    addOrSub = round(random(-1,1));
  g += addOrSub*rgbDiff[0];
  
  addOrSub = 0;
  while (addOrSub == 0)
    addOrSub = round(random(-1,1));
  b += addOrSub*rgbDiff[0];
  
  return color(r,g,b);
}
*/


//GUI Commands
void showProductMenu() {
  nameField.setVisible(true);
  costField.setVisible(true);
  priceField.setVisible(true);
  stockField.setVisible(true);
  complete.setVisible(true);
  
  techSlider.setVisible(true);
  entertainmentSlider.setVisible(true);
  sportsSlider.setVisible(true);
  fashionSlider.setVisible(true);
  homeSlider.setVisible(true);
  artsSlider.setVisible(true);
  healthSlider.setVisible(true);
  
  techLabel.setVisible(true);
  entertainmentLabel.setVisible(true);
  sportsLabel.setVisible(true);
  fashionLabel.setVisible(true);
  homeLabel.setVisible(true);
  artsLabel.setVisible(true);
  healthLabel.setVisible(true);
  nicheLabel.setVisible(true);
  
  storePickLabel.setVisible(true);
  storeDropList.setVisible(true);
  
}

void hideProductMenu() {
  nameField.setVisible(false);
  costField.setVisible(false);
  priceField.setVisible(false);
  stockField.setVisible(false);
  complete.setVisible(false);
  
  techSlider.setVisible(false);
  entertainmentSlider.setVisible(false);
  sportsSlider.setVisible(false);
  fashionSlider.setVisible(false);
  homeSlider.setVisible(false);
  artsSlider.setVisible(false);
  healthSlider.setVisible(false);
  
  techLabel.setVisible(false);
  entertainmentLabel.setVisible(false);
  sportsLabel.setVisible(false);
  fashionLabel.setVisible(false);
  homeLabel.setVisible(false);
  artsLabel.setVisible(false);
  healthLabel.setVisible(false);
  nicheLabel.setVisible(false);
  
  storePickLabel.setVisible(false);
  storeDropList.setVisible(false);
  
}

void showGUIMenu1() {
  popularityLabel.setVisible(true);
  popularitySlider.setVisible(true);
  biasLabel.setVisible(true);
  firstBias.setVisible(true);
  secondBias.setVisible(true);
  thirdBias.setVisible(true);
  ageLabel.setVisible(true);
  avgAgeLabel.setVisible(true);
  avgAgeSlider.setVisible(true);
  sdLabel.setVisible(true);
  sdSlider.setVisible(true);
}

void hideGUIMenu1() {
  popularityLabel.setVisible(false);
  popularitySlider.setVisible(false);
  biasLabel.setVisible(false);
  firstBias.setVisible(false);
  secondBias.setVisible(false);
  thirdBias.setVisible(false);
  ageLabel.setVisible(false);
  avgAgeLabel.setVisible(false);
  avgAgeSlider.setVisible(false);
  sdLabel.setVisible(false);
  sdSlider.setVisible(false);
}

void showGUIMenu2() {
  incomeLabel.setVisible(true);
  incomeField.setVisible(true);
  responsibilityLabel.setVisible(true);
  responsibilitySlider.setVisible(true);
  techDemo.setVisible(true);
  entertainmentDemo.setVisible(true);
  sportsDemo.setVisible(true);
  fashionDemo.setVisible(true);
  homeDemo.setVisible(true);
  artsDemo.setVisible(true);
  healthDemo.setVisible(true);
  demoLabel.setVisible(true);
  resetButton.setVisible(true);
}

void hideGUIMenu2() {
  incomeLabel.setVisible(false);
  incomeField.setVisible(false);
  responsibilityLabel.setVisible(false);
  responsibilitySlider.setVisible(false);
  techDemo.setVisible(false);
  entertainmentDemo.setVisible(false);
  sportsDemo.setVisible(false);
  fashionDemo.setVisible(false);
  homeDemo.setVisible(false);
  artsDemo.setVisible(false);
  healthDemo.setVisible(false);
  demoLabel.setVisible(false);
  resetButton.setVisible(false);
}

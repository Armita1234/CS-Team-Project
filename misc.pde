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



void createCustomer() {
  
}

void createStores() {
  for (int i = 0; i < 8; i++) {
    int col = i % 4;
    int row = i / 4;

    float storeX = col * 187.5;
    float storeY = row * 350;

    allStores[i] = new Store( "Store " + (i + 1), storeX, storeY, i, i == 2, 1, 2, 3, 4, 5, 6, 7);
  }  
}


void fillStores() {
  
  //Create pre-set products (created using gemini because this is grunt work)
  //tech, entertainment, sports, fashion, arts, home, health (Each sums to 30, values 1-10)
  
  //NextGen Tech & Mobile
  allStores[0].name = "NextGen Tech & Mobile";
  int[] smartphoneNiches = {10, 7, 1, 4, 3, 3, 2};
  int[] laptopNiches = {10, 6, 1, 3, 4, 4, 2};
  int[] headphoneNiches = {9, 8, 2, 5, 3, 2, 1};
  int[] mousepadNiches = {7, 4, 1, 3, 5, 7, 3};
  allStores[0].addProduct("Smartphone", 500, 700, 20, smartphoneNiches);
  allStores[0].addProduct("Laptop", 600, 900, 10, laptopNiches);
  allStores[0].addProduct("Headphones", 600, 900, 50, headphoneNiches);
  allStores[0].addProduct("Mousepad", 5, 15, 50, mousepadNiches);
  
  //Aura & Lumiere
  allStores[1].name = "Aura & Lumiere";
  int[] foundationNiches = {1, 3, 1, 10, 5, 3, 7};
  int[] mascaraNiches = {1, 3, 1, 10, 5, 3, 7};
  int[] mirrorNiches = {1, 3, 1, 10, 5, 6, 4};
  allStores[1].addProduct("Foundation", 20, 50, 50, foundationNiches);
  allStores[1].addProduct("Mascara", 15, 30, 50, mascaraNiches);
  allStores[1].addProduct("Makeup Mirror", 20, 40, 30, mirrorNiches);
  
  //Stride & Peak
  allStores[3].name = "Stride & Peak";
  int[] windbreakerNiches = {2, 2, 8, 8, 2, 2, 6};
  int[] runningShoesNiches = {2, 2, 9, 7, 1, 1, 8};
  int[] braceletNiches = {5, 2, 8, 6, 1, 1, 7};
  int[] headbandNiches = {1, 2, 10, 5, 3, 1, 8};
  allStores[3].addProduct("Windbreaker", 20, 35, 70, windbreakerNiches);
  allStores[3].addProduct("Running Shoes", 40, 80, 80, runningShoesNiches);
  allStores[3].addProduct("Fitness Bracelet", 30, 70, 30, braceletNiches);
  allStores[3].addProduct("Headband", 10, 15, 50, headbandNiches);
  
  //The Canvas & Thread (allStores[7])
  allStores[7].name = "The Canvas & Thread";
  int[] denimJacketNiches = {1, 4, 2, 10, 7, 3, 3};
  int[] graphicTeeNiches = {2, 6, 3, 9, 7, 2, 1};
  int[] cargoPantsNiches = {1, 3, 5, 10, 5, 3, 3};
  int[] beanieNiches = {1, 3, 6, 9, 5, 2, 4};
  allStores[7].addProduct("Denim Jacket", 45, 85, 40, denimJacketNiches);
  allStores[7].addProduct("Graphic Tee", 15, 30, 80, graphicTeeNiches);
  allStores[7].addProduct("Cargo Pants", 35, 65, 50, cargoPantsNiches);
  allStores[7].addProduct("Knit Beanie", 12, 25, 60, beanieNiches);

  //Chapter & Verse (allStores[4])
  allStores[4].name = "Chapter & Verse";
  int[] novelNiches = {1, 10, 1, 2, 9, 4, 3};
  int[] fountainPenNiches = {3, 4, 1, 4, 10, 6, 2};
  int[] journalNiches = {1, 5, 1, 3, 9, 5, 6};
  int[] mangaNiches = {2, 10, 2, 4, 9, 2, 1};
  allStores[4].addProduct("Bestselling Novel", 15, 30, 70, novelNiches);
  allStores[4].addProduct("Fountain Pen", 25, 60, 30, fountainPenNiches);
  allStores[4].addProduct("Leather Journal", 15, 35, 50, journalNiches);
  allStores[4].addProduct("Manga Volume", 10, 20, 90, mangaNiches);

  //Hearth & Haven (allStores[5])
  allStores[5].name = "Hearth & Haven";
  int[] candleNiches = {1, 3, 1, 3, 6, 10, 6};
  int[] pillowNiches = {1, 2, 1, 5, 6, 10, 5};
  int[] planterNiches = {1, 2, 1, 3, 7, 10, 6};
  int[] wallArtNiches = {1, 4, 1, 4, 10, 8, 2};
  allStores[5].addProduct("Scented Candle", 15, 35, 60, candleNiches);
  allStores[5].addProduct("Throw Pillow", 20, 45, 45, pillowNiches);
  allStores[5].addProduct("Ceramic Planter", 15, 40, 40, planterNiches);
  allStores[5].addProduct("Framed Wall Art", 30, 90, 25, wallArtNiches);

  //Silver & Stone (allStores[6])
  allStores[6].name = "Silver & Stone";
  int[] necklaceNiches = {1, 4, 2, 10, 7, 3, 3};
  int[] luxuryWatchNiches = {5, 4, 4, 10, 4, 1, 2};
  int[] studEarringsNiches = {1, 4, 3, 10, 6, 3, 3};
  int[] ringNiches = {1, 4, 2, 10, 8, 3, 2};
  allStores[6].addProduct("Silver Necklace", 40, 120, 35, necklaceNiches);
  allStores[6].addProduct("Luxury Watch", 150, 500, 15, luxuryWatchNiches);
  allStores[6].addProduct("Stud Earrings", 25, 75, 50, studEarringsNiches);
  allStores[6].addProduct("Gemstone Ring", 60, 250, 25, ringNiches);
  
}

void clearStore(Store s) {
  if (s == null) { //Failsafe
    return;
  }
  
  s.products.clear(); //Clears the selected store's products
  s.numberOfProducts = 0; //Resets product counter to 0
  
  for (int i = 0; i < 7; i++) { //Resetting products
    s.productNames[i] = null;
    s.purchaseCosts[i] = 0;
    s.salePrices[i] = 0;
    s.stock[i] = 0;
    s.quantitySold[i] = 0;
  }
  
  for(int i = 0; i < s.niches.length; i++) { //Removes niches
    s.niches[i] = 0;
  }
}

//GUI Commands
  
  //GUI commands below show different windows
void showProductMenu() {
  nameField.setVisible(true);
  costField.setVisible(true);
  priceField.setVisible(true);
  stockField.setVisible(true);
  complete.setVisible(true);
  removeButton.setVisible(true);
  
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
  removeButton.setVisible(false);
  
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

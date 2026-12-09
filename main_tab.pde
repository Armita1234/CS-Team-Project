//MAIN TAB CODE
import g4p_controls.*;

float theta = 0;

int numProducts = 1;
ArrayList<GPanel> productPanels = new ArrayList<GPanel>();  //Using arraylist because it has indexOf method
GPanel openProductPanel;

Store[] allStores = new Store[8];
boolean mainStoreOpen = false;
boolean storeOpen = false;
Store openStore;
boolean createProductOpen = false;
boolean guiPage2 = false;

color[] allColours = {color(227, 66, 52), color(0, 47, 167), color(154, 185, 60), color(112, 41, 99), color(54, 156, 166), color(198, 134, 42), color(94, 83, 86), color(128, 214, 185)};

ArrayList<Customer> allCustomers = new ArrayList<Customer>();
PVector[] storeCorners = {new PVector(10,10), new PVector(130,10), new PVector(250,10), new PVector(370,10), new PVector(10,210), new PVector(130,210), new PVector(250,210), new PVector(370,210)};
boolean drawPatches = false;
boolean showLayouts = true;


float avgAge = 22;
float sdAge = 12;
float avgInc = 46300; 
float avgRes = 50;
float sdRes = 10;

void setup() {
  size(1050, 450);
  createGUI();
  
  //Open product menu if we start in expanded
  if (createProductOpen) {
    showProductMenu();
    hideGUIMenu1();
    pageFlip.setVisible(false);
    hideGUIMenu2();
  }
  else {
    hideProductMenu();
    showGUIMenu1();
    pageFlip.setVisible(true);
    hideGUIMenu2();
  }

  for (int i = 0; i < 8; i++) {
    int col = i % 4;
    int row = i / 4;

    float storeX = col * 187.5;
    float storeY = row * 350;

    allStores[i] = new Store( "Store " + (i + 1), storeX, storeY, i, i == 2, 1, 2, 3, 4, 5, 6, 7);
  }    
  
  //println(allStores[0].patches[0].x);
  //println(allStores[0].scaleX);
  println(storeDropList.getSelectedIndex());
}

void draw() {
  if (storeOpen)
    println(openStore.slot);
  else
    println("No store open");
  
  //Customer stuff
  if (allCustomers.size() < round(20*popularitySlider.getValueF())) {
    float[] modifiedInterests = new float[7];
    for(int i = 0; i < 7; i++) {
      float baseInterest = round(random(1,10));
      modifiedInterests[i] = getInterestBias(i, baseInterest);
    }
    allCustomers.add(new Customer("Customer " + str(allCustomers.size() + 1), round(randomGaussian()*sdAge + avgAge), getCustomerIncome()*random(0.8,1.2), randomGaussian()*sdRes+avgRes, round(random(0,1))*750, random(150,300), modifiedInterests));
  }
    
  for (int i = allCustomers.size()-1; i >= 0; i--) { //There was a concurrentModificationException when I tried looping through it normally. Gemini told me it was because allCustomers can be modified inside the loop, so we should loop backwards
    Customer c = allCustomers.get(i);
    c.timeLeft--;
    
    if (c.timeLeft <= 1) {   //Out of time
      if (c.x >= 250) {
        if (c.currentStore != null) { //Exit store first
          c.destinations.add(c.currentStore.patches[12].getRandomPoint());
          c.destinations.add(c.currentStore.patches[13].getRandomPoint());
          float why = 0;
          if (c.currentStore.slot < 4)
            why = 100;
          else
            why = c.currentStore.y;
          c.destinations.add(new PVector(random(c.currentStore.x+50*c.currentStore.scaleX, c.currentStore.x+70*c.currentStore.scaleX), why));
        }
        c.destinations.add(new PVector(750,random(100,200),1));
      }
      else {
        if (c.currentStore != null) { //Exit store first
          c.destinations.add(c.currentStore.patches[12].getRandomPoint());
          c.destinations.add(c.currentStore.patches[13].getRandomPoint());
          float why = 0;
          if (c.currentStore.slot < 4)
            why = 100;
          else
            why = c.currentStore.y;
          c.destinations.add(new PVector(random(c.currentStore.x+50*c.currentStore.scaleX, c.currentStore.x+70*c.currentStore.scaleX), why));
        }
        c.destinations.add(new PVector(0,random(100,200),1));
      }
    }
    
    c.move(); //Notice how drawMe isn't here. That's because we draw differently depending on the view
  }
    
    
  
  if (createProductOpen) {  //createProductOpen means storeOpen has to be true
    fill(255);
    rect(0,0,width,height);
    fill(0);
    text("Create New Product:", 100,25);
    
    openStore.drawWithProducts();
    
    for (Customer c : allCustomers) {
      if (openStore.contains(c.x,c.y))
        c.drawMeMedium();
    }
  }
  
  else if (storeOpen) {
    if (mainStoreOpen)
      allStores[2].drawInterior();
    else
      openStore.drawInterior();
    
    for (Customer c : allCustomers) {
      if (openStore.contains(c.x, c.y)) 
        c.drawMeBig();
    }
    
  } //End of zoomed in view logic
  
  
  else {
    background(243, 233, 220);
    fill(255);
    strokeWeight(2);
    rect(750,0,1050,450);
    fill(0);
    fill(0);
    textAlign(CENTER);
    textSize(25);
    text("CONSUMR - SHOPPING MALL", 340, 55);
    if (!guiPage2) {
      drawBellCurve(770, 280, 260, 130, avgAge, sdAge); //ONLY drawn when on first page of GUI
    }

    for (int i = 0; i < allStores.length; i++) {
      allStores[i].drawStores();
    }    
     textSize(15);
     text("Your Store", 465, 93); 
    //Draw all customers
    for (Customer c : allCustomers)
      c.drawMeSmall();      
  }  
} //End of Draw

void drawBellCurve(float topx, float topy, float graphWidth, float graphHeight, float avg, float deviation) { //Visually displays the bell curve at the side of the GUI
  stroke(0);
  noFill();
  beginShape(); //Creates a custom shape rather than preset ones
  
  for(float x = 0; x <= graphWidth; x+= 1) {
    float value = map(x, 0, graphWidth, 0, 100); //Takes in x (0, graphWidth) and moves it to 0,100
    
    //Creating math for the Gaussian Function
    float exponent = -0.5 * sq((value-avg)/deviation); //Covers the math in the exponent of the function 
    float normY = exp(exponent); //Actually changes the exponent to an exponent
    float screenX = topx + x;
    float screenY = (topy + graphHeight) - (normY * graphHeight); //screenX & screenY graph it
    
    vertex(screenX, screenY); //Plots the points down at any given point
  }
  endShape(); //Ends the shape, yay
  
  //Highlights the vertex of the graph
  float averageX = topx + map(avg, 0, 100, 0, graphWidth);
  stroke(255,0,0);
  
  line(averageX, topy-5, averageX, topy + graphHeight);
  textSize(10);
  text(int(avg), averageX, topy - 10);
  
  stroke(255,0,0,125); //Fourth value makes it semi-transparent so you can still see the graph
  line(topx, topy + graphHeight, topx + graphWidth, topy + graphHeight); //Baseline
 
} 

float getInterestBias(int currentNiche, float baseInterest) { //Used to calculate a customer's interest in a specific niche through (bI*(1.5^n)
  int n = 0;
  
  if (firstBias != null && firstBias.getSelectedIndex() == currentNiche) {
    n++;
  }
  
  if (secondBias != null && secondBias.getSelectedIndex() == currentNiche) {
    n++;
  }  
  
  if (thirdBias != null && thirdBias.getSelectedIndex() == currentNiche) {
    n++;
  }
  
  return baseInterest*pow(1.5,n);
}
  
float getCustomerIncome() { //Rolls a coin to see customer's income
  float chosenIncome = avgInc;
  if (incomeField != null) {
    String incomeText = incomeField.getText().trim();
    if (incomeText.length() > 0) { //Failsafe
      float incomeValue = float(incomeText);
      if (!Float.isNaN(incomeValue)) { //Makes sure value is a number
        chosenIncome = incomeValue;
      }
    }
  }
  
  int coinflip = int(random(1,3));
  if (coinflip == 1) {
    return chosenIncome; //Winning the coinflip assigns a customer with typed income
  }
  else {
    return random(45000,200000); //Losing the coinflip assigns customer with select income range
  }
}

void mouseClicked() {
  if (createProductOpen) {
    storeOpen = true;
    openStore = allStores[storeDropList.getSelectedIndex()];
  }
  
  if (!createProductOpen) {
    if (!storeOpen && !mainStoreOpen) {
      for (Store s : allStores) {
        if (s.contains(mouseX,mouseY)) {
          storeOpen = true;
          openStore = s;
          hideGUIMenu1();
          pageFlip.setVisible(false);
          hideGUIMenu2();
          guiPage2 = false;
          pageFlip.setText("Page 1 of 2");
        }
      }
      
      if (allStores[2].contains(mouseX, mouseY)) {
        mainStoreOpen = true;
        createProductOpen = false;
        hideGUIMenu1();
        pageFlip.setVisible(false);
        hideGUIMenu2();
        guiPage2 = false;
        pageFlip.setText("Page 1 of 2");
        hideProductMenu();
      }
    } 
    
    else {
      storeOpen = false;
      mainStoreOpen = false;
      hideProductMenu();
      showGUIMenu1();
      pageFlip.setVisible(true);
      hideGUIMenu2();
      guiPage2 = false;
      pageFlip.setText("Page 1 of 2");
      openStore = null;
    }
  }
}

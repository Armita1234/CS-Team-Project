//MAIN TAB CODE
import g4p_controls.*;

int numProducts = 1;
ArrayList<GPanel> productPanels = new ArrayList<GPanel>();  //Using arraylist because it has indexOf method
GPanel openProductPanel;

Store[] allStores = new Store[8];
boolean mainStoreOpen = false;

ArrayList<Customer> allCustomers = new ArrayList<Customer>();
PVector[] storeCorners = {new PVector(10,10), new PVector(130,10), new PVector(250,10), new PVector(370,10), new PVector(10,210), new PVector(130,210), new PVector(250,210), new PVector(370,210)};
boolean drawPatches = true;
boolean showLayouts = true;


float avgAge = 28;
float sdAge = 5;
float avgInc = 46300; 
float sdInc = 10000;
float avgRes = 50;
float sdRes = 10;

void setup() {
  size(1050, 450);
  createGUI();
  
  //Open product menu if we start in expanded
  if (mainStoreOpen)
    showProductMenu();
  else
    hideProductMenu();

  for (int i = 0; i < 8; i++) {
    int col = i % 4;
    int row = i / 4;

    float storeX = col * 187.5;
    float storeY = row * 350;

    allStores[i] = new Store( "Store " + (i + 1), storeX, storeY, i, i == 2, 1, 2, 3, 4, 5, 6, 7);
  }
  
  for (Store s : allStores)
    println(s.products.size());
  
  println(allStores[0].patches[0].x);
  println(allStores[0].scaleX);
}

void draw() {
  
  
  //Customer stuff
  if (allCustomers.size() < 20)
    allCustomers.add(new Customer("Customer " + str(allCustomers.size() + 1), round(randomGaussian()*sdAge + avgAge), randomGaussian()*sdInc+avgInc, randomGaussian()*sdRes+avgRes, round(random(0,1))*750, random(150,300), round(random(1,10)), round(random(1,10)), round(random(1,10)), round(random(1,10)), round(random(1,10)), round(random(1,10)), round(random(1,10))));
    
  for (int i = allCustomers.size()-1; i >= 0; i--) { //There was a concurrentModificationException when I tried looping through it normally. Gemini told me it was because allCustomers can be modified inside the loop, so we should loop backwards
    Customer c = allCustomers.get(i);
    c.timeLeft--;
    
    if (c.timeLeft <= 1) {   //Out of time
      if (c.x >= 250)
        c.destinations.add(new PVector(500,random(100,200),1));
      else
        c.destinations.add(new PVector(0,random(100,200),1));
    }
    
    c.move(); //Notice how drawMe isn't here. That's because we draw differently depending on the view
  }
    
    
  
  
  if (mainStoreOpen) {
    allStores[2].drawInterior();
    
    for (Customer c : allCustomers) {
      if (allStores[2].contains(c.x, c.y)) 
        c.drawMeBig();
    }
    
    
  } //End of zoomed in view logic
  
  
  else {
    background(225);
    fill(255);
    strokeWeight(2);
    rect(750,0,1050,450);
    fill(0);
    text("gui will be going here!!", 900,50);
    fill(0);
    textAlign(CENTER);
    textSize(25);
    text("CONSUMR - SHOPPING MALL", 340, 55);

    for (int i = 0; i < allStores.length; i++) {
      allStores[i].drawStores();
    }
    
    
    //Draw all customers
    for (Customer c : allCustomers)
      c.drawMeSmall();
      

  }
  

 

 
}

float getBellCurve() { //Formula to determine average age, and deviations from it; values will be replaced at the end when GUI is being made
  int medianAge = 20;
  int ageDeviation = 30;
  
  float finalAge = medianAge + (randomGaussian() * ageDeviation);
  return finalAge;
}

void keyPressed() {
  if (key == ',') {
    if (!mainStoreOpen) {
      if (allStores[2].contains(mouseX, mouseY)) {
        mainStoreOpen = true;
        showProductMenu(); //For this part, it might be the other way around
      }
    } 
    
    else {
      mainStoreOpen = false;
      hideProductMenu();
    }
  }
}

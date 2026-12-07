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


color[] allColours = {color(227, 66, 52), color(0, 47, 167), color(154, 185, 60), color(112, 41, 99), color(54, 156, 166), color(198, 134, 42), color(94, 83, 86), color(128, 214, 185)};

ArrayList<Customer> allCustomers = new ArrayList<Customer>();
PVector[] storeCorners = {new PVector(10,10), new PVector(130,10), new PVector(250,10), new PVector(370,10), new PVector(10,210), new PVector(130,210), new PVector(250,210), new PVector(370,210)};
boolean drawPatches = false;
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
  if (createProductOpen)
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
  
  
  
  //Make placeholder products for stores
  int[] nary = {1, 2, 3, 4, 5, 6, 7};
  for (Store s : allStores) {
    s.addProduct("a", 10, 15, 999999, nary);
    println(s.products.size());
  }
  
  //println(allStores[0].patches[0].x);
  //println(allStores[0].scaleX);
}

void draw() {

  //Customer stuff
  if (allCustomers.size() < 20)
    allCustomers.add(new Customer("Customer " + str(allCustomers.size() + 1), round(randomGaussian()*sdAge + avgAge), randomGaussian()*sdInc+avgInc, randomGaussian()*sdRes+avgRes, round(random(0,1))*750, random(150,300), round(random(1,10)), round(random(1,10)), round(random(1,10)), round(random(1,10)), round(random(1,10)), round(random(1,10)), round(random(1,10))));
    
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
    
    
  
  if (storeOpen) {
    if (mainStoreOpen)
      allStores[2].drawInterior();
    else
      openStore.drawInterior();
    
    for (Customer c : allCustomers) {
      if (openStore.contains(c.x, c.y)) 
        c.drawMeBig();
    }
    
  } //End of zoomed in view logic
  
  else if (createProductOpen) {
    fill(255);
    rect(0,0,width,height);
    fill(0);
    text("Create New Product:", 100,25);
  }
  
  
  else {
    background(243, 233, 220);
    fill(255);
    strokeWeight(2);
    rect(750,0,1050,450);
    fill(0);
    text("gui will be going here!!", 900,50);
    fill(0);
    textAlign(CENTER);
    textSize(25);
    text("CONSUMR - SHOPPING MALL", 340, 55);
    drawBellCurve(770, 290, 260, 130, avgAge, sdAge);

    for (int i = 0; i < allStores.length; i++) {
      allStores[i].drawStores();
    }    
    
    //Draw all customers
    for (Customer c : allCustomers)
      c.drawMeSmall();      
  }  
}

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
  
  ///////////////////////////////////////////////////////////////////////////////////////////////////
  
  noFill();
  stroke(0);
  strokeWeight(3);
  circle(width/2+46.25*cos(theta), height/2+46.25*sin(theta), 32.5);
  
  fill(0,255,0);
  theta += 0.01;
  beginShape();
  vertex(width/2+40*cos(theta)+15*cos(theta+PI/2), height/2+40*sin(theta)+15*sin(theta+PI/2));
  vertex(width/2+40*cos(theta)-15*cos(theta+PI/2), height/2+40*sin(theta)-15*sin(theta+PI/2));
  vertex(width/2+65*cos(theta)-20*cos(theta+PI/2), height/2+65*sin(theta)-20*sin(theta+PI/2));
  vertex(width/2+65*cos(theta)+20*cos(theta+PI/2), height/2+65*sin(theta)+20*sin(theta+PI/2));
  endShape(CLOSE);
      
      
}  //End of draw

void keyPressed() {
  if (key == ',') {
    if (!storeOpen) {
      for (Store s : allStores) {
        if (s.contains(mouseX,mouseY)) {
          storeOpen = true;
          openStore = s;
        }
      }
      
      if (allStores[2].contains(mouseX, mouseY)) {
        mainStoreOpen = true;
        createProductOpen = false;
        hideProductMenu();
      }
    } 
    
    else {
      storeOpen = false;
      mainStoreOpen = false;
      openStore = null;
    }
  }
  if (key == ']') {
    if (!createProductOpen) {
      createProductOpen = true;
      mainStoreOpen = false;
      showProductMenu();
    }
    else {
      createProductOpen = false;
      hideProductMenu();
    }
  }
}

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


float avgAge = 28;
float sdAge = 5;
float avgInc = 46300; 
float sdInc = 10000;
float avgRes = 50;
float sdRes = 10;


void setup() {
  size(750, 450);
  createGUI();

  for (int i = 0; i < 8; i++) {
    int col = i % 4;
    int row = i / 4;

    float storeX = col * 187.5;
    float storeY = row * 350;

    allStores[i] = new Store(
      "Store " + (i + 1),
      storeX,
      storeY,
      i,
      i == 2
    );
  }
}

void draw() {
  if (mainStoreOpen) {
    allStores[2].drawInterior();
  } else {
    background(225);

    fill(0);
    textAlign(CENTER);
    textSize(25);
    text("CONSUMR - SHOPPING MALL", 340, 55);

    for (int i = 0; i < allStores.length; i++) {
      allStores[i].drawStores();
    }
  }
}

void mousePressed() {
  if (!mainStoreOpen) {
    if (allStores[2].contains(mouseX, mouseY)) {
      mainStoreOpen = true;
    }
  } else {
    mainStoreOpen = false;
  }
}

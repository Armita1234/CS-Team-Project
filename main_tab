//MAIN TAB CODE
Store[] allStores = new Store[8];

boolean mainStoreOpen = false;

void setup() {
  size(750, 450);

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

class Store {
  String name;
  float x, y;
  int slot;
  
  boolean isMainStore;
  
  int[] niches = new int[7];

  float inBank;
  float revenue;
  float costOfGoodsSold;
  float netProfit;

  int employees;
  float decoration;

  String[] productNames = new String[7];
  float[] purchaseCosts = new float[7];
  float[] salePrices = new float[7];
  int[] stock = new int[7];
  int[] quantitySold = new int[7];
  
  int numberOfProducts = 0;

  float storeWidth = 187.5;
  float storeHeight = 100;

  Store(String name, float x, float y, int slot, boolean isMainStore) {
    
    this.name = name;
    this.x = x;
    this.y = y;
    this.slot = slot;
    this.isMainStore = isMainStore;
    
        
    revenue = 0;
    costOfGoodsSold = 0;
    netProfit = 0;
        
    if (!isMainStore) {
      for (int i = 0; i < niches.length; i++) {
        niches[i] = int(random(0, 11));
      }
      
    }
  }

  void drawStores() {
    
    stroke(0);
    strokeWeight(2);
    
    if (isMainStore) {
      fill(255, 210, 100);
    }
    else {
      fill(190, 195, 205);
    }
    
    rect(x, y, storeWidth, storeHeight);
    
    fill(0);
    textAlign(CENTER);
    textSize(13);
    text(name, x + storeWidth/2, y + 25);
    
    if (isMainStore) {
      textSize(11);
      text("YOUR STORE", x + storeWidth/2, y + 60);
    }
  }

  boolean contains(float mx, float my) {
    return mx >= x && mx <= x + storeWidth && my >= y && my <= y + storeHeight;
  }

  void setNicheRanking(int nicheIndex, int ranking) {
    if (isMainStore && nicheIndex >= 0 && nicheIndex < 7) {
      if (ranking < 0) {
        ranking = 0;
        }

     if (ranking > 10) {
        ranking = 10;
        }

      niches[nicheIndex] = ranking;    
    }
  }

  void addProduct(String productName, float purchaseCost, float salePrice, int quantity) {
    if (isMainStore && numberOfProducts < 7) {
      
      productNames[numberOfProducts] = productName;
      purchaseCosts[numberOfProducts] = purchaseCost;
      salePrices[numberOfProducts] = salePrice;
      stock[numberOfProducts] = quantity;
      quantitySold[numberOfProducts] = 0;
      numberOfProducts++;
    }
  }
 
  float getProductProfit(int productIndex) {
    if (productIndex < 0 || productIndex >= numberOfProducts) {
      return 0;
    }

    return (salePrices[productIndex] - purchaseCosts[productIndex])* quantitySold[productIndex];
  }

  float getProductMargin(int productIndex) {
    if (productIndex < 0 || productIndex >= numberOfProducts || salePrices[productIndex] == 0) {
      return 0;
    }
    
    return ((salePrices[productIndex] - purchaseCosts[productIndex]) / salePrices[productIndex]) * 100;
  }
  

  void calculateRevenue() {   
    revenue = 0; 
    for (int i = 0; i < numberOfProducts; i++) {
      revenue += salePrices[i] * quantitySold[i];
    }
  }

  void calculateCOGS() {
    costOfGoodsSold = 0;
    for (int i = 0; i < numberOfProducts; i++) {
      costOfGoodsSold += purchaseCosts[i] * quantitySold[i];
    }
  }

  void calculateNetProfit() {
    calculateRevenue();
    calculateCOGS();
    netProfit = revenue - costOfGoodsSold;
  }

  void drawInterior() {
    if (!isMainStore) {
      return;
    }
    
    background(235);

      drawProfitPanel();
    }
    

  
void drawProfitPanel() {
  fill(235);
  stroke(80);
  rect(width - 250, 0, 250, height);

  fill(0);
  textAlign(LEFT);
  textSize(20);
  text("STORE FINANCES", width - 235, 35);

  calculateNetProfit();
  
  textSize(14);
  text("Revenue: $" + nf(revenue, 0, 2), width - 235, 75);

  text("Product Costs: $" + nf(costOfGoodsSold, 0, 2), width - 235, 105);

  text("Net Profit: $" + nf(netProfit, 0, 2), width - 235, 135);

  line(width - 235, 155, width - 15, 155);

  textSize(17);
  text("PRODUCT INFORMATION", width - 235, 185);

  textSize(12);

  for (int i = 0; i < numberOfProducts; i++) {
    int productY = 220 + i * 38;

    text(productNames[i], width - 235, productY);

    text("Stock: " + stock[i] + "   Sold: " + quantitySold[i], width - 235, productY + 15);

    text("Profit per item: $" + nf(salePrices[i] - purchaseCosts[i], 0, 2), width - 235, productY + 30);
  }
}
}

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
  ArrayList<Product> products;
  Patch[] patches;
//<<<<<<< Updated upstream
  
  Store(String name, float x, float y, int slot, boolean isMainStore) {
    this(name, x, y, slot, isMainStore, 0, 0, 0, 0, 0, 0, 0);
  }
  
//=======

//>>>>>>> Stashed changes
  Store(String name, float x, float y, int slot, boolean isMainStore, int n1, int n2, int n3, int n4, int n5, int n6, int n7) {
    
    this.name = name;
    this.x = x;
    this.y = y;
    this.slot = slot;
    this.isMainStore = isMainStore;
    
   this.products = new ArrayList<Product>();
    
    int[] tempNiches = {n1,n2,n3,n4,n5,n6,n7};
    this.niches = new int[7];
    for (int i = 0; i < 7; i++) 
      this.niches[i] = tempNiches[i];

    revenue = 0;
    costOfGoodsSold = 0;
    netProfit = 0;
        
    if (!isMainStore) {
      for (int i = 0; i < niches.length; i++) {
        niches[i] = int(random(0, 11));
      }
      
    }
    
      //Fill in patches
    this.patches = new Patch[14];
    if (this.slot < 4) {
      this.patches[0] = new Patch(this.x+50, this.y+68, 20, 10);
      this.patches[1] = new Patch(this.x+20, this.y+63, 13, 10);
      this.patches[2] = new Patch(this.x+14, this.y+44, 4, 18);
      this.patches[3] = new Patch(this.x+30,this.y+32, 4, 12);
      this.patches[4] = new Patch(this.x+25, this.y+16, 8, 10);
      this.patches[5] = new Patch(this.x+36, this.y+14, 15, 4);
      this.patches[6] = new Patch(this.x+60, this.y+16, 10, 10);
      this.patches[7] = new Patch(this.x+50, this.y+44, 4, 13);
      this.patches[8] = new Patch(this.x+66, this.y+32, 4, 12);
      this.patches[9] = new Patch(this.x+70, this.y+14, 18, 4);
      this.patches[10] = new Patch(this.x+90, this.y+16, 10,10);
      this.patches[11] = new Patch(this.x+102, this.y+28, 4, 16);
      this.patches[12] = new Patch(this.x+90, this.y+47, 10, 5);
      this.patches[13] = new Patch(this.x+75, this.y+59, 10, 5);
    }
    
    
    else {
      this.patches[0] = new Patch(this.x+50, this.y+2, 20, 10);
      this.patches[1] = new Patch(this.x+20, this.y+7, 13, 10);
      this.patches[2] = new Patch(this.x+14, this.y+18, 4, 18);
      this.patches[3] = new Patch(this.x+30,this.y+36, 4, 12);
      this.patches[4] = new Patch(this.x+25, this.y+54, 8, 10);
      this.patches[5] = new Patch(this.x+36, this.y+62, 15, 4);
      this.patches[6] = new Patch(this.x+60, this.y+54, 10, 10);
      this.patches[7] = new Patch(this.x+50, this.y+23, 4, 13);
      this.patches[8] = new Patch(this.x+66, this.y+36, 4, 12);
      this.patches[9] = new Patch(this.x+70, this.y+62, 18, 4);
      this.patches[10] = new Patch(this.x+90, this.y+54, 10,10);
      this.patches[11] = new Patch(this.x+102, this.y+36, 4, 16);
      this.patches[12] = new Patch(this.x+90, this.y+28, 10, 5);
      this.patches[13] = new Patch(this.x+75, this.y+16, 10, 5);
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
    
    
    //Draw layout if we want to
    if (showLayouts) {
      
      //Checkout
      fill(255,255,0);
      strokeWeight(1);
      if (this.slot < 4)
        rect(this.x+91.5,this.y+63,26,15);
      else
        rect(this.x+91.5,this.y+2,26,15);
      
      
      //Shelves are 12 wide
      fill(180,180,255);
      
      if (this.slot < 4) {
        rect(this.x, this.y+15, 12, 50);
        rect(this.x+36, this.y+30, 12, 30);
        rect(this.x+72, this.y+30, 12, 20);
        rect(this.x+18, this.y, 40, 12);
        rect(this.x+62, this.y, 40, 12);
        rect(this.x+108, this.y+15, 12,35);
        
      }
      
      else {
        rect(this.x, this.y+15, 12, 50);       //Shelf a
        rect(this.x+36, this.y+20, 12, 30);    //Shelf b
        rect(this.x+72, this.y+30, 12, 20);    //Shelf f
        rect(this.x+18, this.y+68, 40, 12);    //Shelf c
        rect(this.x+62, this.y+68, 40, 12);    //Shelf d
        rect(this.x+108, this.y+30, 12,35);    //Shelf e
      }
      
    } // end of if showing layouts
    
    
    
    //Patches if selected
    if (drawPatches) {
      for (Patch p : this.patches)
        p.drawMe();
    }
    
    
    //Text
    fill(0);
    textAlign(CENTER);
    textSize(13);
    text(name, x + storeWidth/2, y + 25);
    
    if (isMainStore) {
      textSize(11);
      text("YOUR STORE", x + storeWidth/2, y + 60);
    }
    
    
    
  } //End of drawStores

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

  void addProduct(String productName, float purchaseCost, float salePrice, int quantity, int[] nicheValues) {
    if (isMainStore && numberOfProducts < 7) {
      
      productNames[numberOfProducts] = productName;
      purchaseCosts[numberOfProducts] = purchaseCost;
      salePrices[numberOfProducts] = salePrice;
      stock[numberOfProducts] = quantity;
      quantitySold[numberOfProducts] = 0;
      numberOfProducts++;
      
      Product newProduct = new Product(productName, purchaseCost, salePrice, quantity, nicheValues);
      products.add(newProduct);
      this.niches = Product.getNicheAverage(this.products);
      
      printArray(this.niches); //This is a debug check -  remove if you'd like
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

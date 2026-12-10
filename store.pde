class Store {
//Fields

  //Store characteristics
  String name;
  float x, y;
  int slot;
  boolean isMainStore;
  float decoration;

  //Store interests and appearance
  int[] niches = new int[7];
  color branding;

  //Store finances
  float inBank;
  float revenue;
  float costOfGoodsSold;
  float netProfit;

  //Product information  
  String[] productNames = new String[7];
  float[] purchaseCosts = new float[7];
  float[] salePrices = new float[7];
  int[] stock = new int[7];
  int[] quantitySold = new int[7];
  
  int numberOfProducts = 0;

  //Store dimensions and scaling
  float storeWidth = 187.5;
  float storeHeight = 100;
  float scaleX=storeWidth/120;
  float scaleY=storeHeight/80;
  
  //Products
  ArrayList<Product> products;
  Patch[] patches;

  //Constructor 
  Store(String name, float x, float y, int slot, boolean isMainStore, int n1, int n2, int n3, int n4, int n5, int n6, int n7) {
    
    this.name = name;
    this.x = x;
    this.y = y;
    this.slot = slot;
    this.isMainStore = isMainStore;
    
    this.products = new ArrayList<Product>();
    this.branding = allColours[slot];
    
    //Sets the store's seven niche values
    int[] tempNiches = {n1,n2,n3,n4,n5,n6,n7};
    this.niches = new int[7];
    for (int i = 0; i < 7; i++) 
      this.niches[i] = tempNiches[i];

    //Initializes the store's financial information
    revenue = 0;
    costOfGoodsSold = 0;
    netProfit = 0;
    
    //Assigns niche rankings to non-main stores
    if (!isMainStore) {
      for (int i = 0; i < niches.length; i++) {
        niches[i] = int(random(0, 11));
      }
    }
    
    //Creates patches for customers
    this.patches = new Patch[14];
    
    //Bottom row
    if (this.slot < 4) {
      this.patches[0] = new Patch(this.x+50*scaleX, this.y+68*scaleY, 20*scaleX, 10*scaleY);
      this.patches[1] = new Patch(this.x+20*scaleX, this.y+63*scaleY, 13*scaleX, 10*scaleY);
      this.patches[2] = new Patch(this.x+14*scaleX, this.y+44*scaleY, 4*scaleX, 18*scaleY);
      this.patches[3] = new Patch(this.x+30*scaleX,this.y+32*scaleY, 4*scaleX, 12*scaleY);
      this.patches[4] = new Patch(this.x+25*scaleX, this.y+16*scaleY, 8*scaleX, 10*scaleY);
      this.patches[5] = new Patch(this.x+36*scaleX, this.y+14*scaleY, 15*scaleX, 4*scaleY);
      this.patches[6] = new Patch(this.x+60*scaleX, this.y+16*scaleY, 10*scaleX, 10*scaleY);
      this.patches[7] = new Patch(this.x+50*scaleX, this.y+44*scaleY, 4*scaleX, 13*scaleY);
      this.patches[8] = new Patch(this.x+66*scaleX, this.y+32*scaleY, 4*scaleX, 12*scaleY);
      this.patches[9] = new Patch(this.x+70*scaleX, this.y+14*scaleY, 18*scaleX, 4*scaleY);
      this.patches[10] = new Patch(this.x+90*scaleX, this.y+16*scaleY, 10*scaleX,10*scaleY);
      this.patches[11] = new Patch(this.x+102*scaleX, this.y+28*scaleY, 4*scaleX, 16*scaleY);
      this.patches[12] = new Patch(this.x+90*scaleX, this.y+47*scaleY, 10*scaleX, 5*scaleY);
      this.patches[13] = new Patch(this.x+75*scaleX, this.y+59*scaleY, 10*scaleX, 5*scaleY);
    }
    
    //Top row
    else {
      this.patches[0] = new Patch(this.x+50*scaleX, this.y+2*scaleY, 20*scaleX, 10*scaleY);
      this.patches[1] = new Patch(this.x+20*scaleX, this.y+7*scaleY, 13*scaleX, 10*scaleY);
      this.patches[2] = new Patch(this.x+14*scaleX, this.y+18*scaleY, 4*scaleX, 18*scaleY);
      this.patches[3] = new Patch(this.x+30*scaleX,this.y+36*scaleY, 4*scaleX, 12*scaleY);
      this.patches[4] = new Patch(this.x+25*scaleX, this.y+54*scaleY, 8*scaleX, 10*scaleY);
      this.patches[5] = new Patch(this.x+36*scaleX, this.y+62*scaleY, 15*scaleX, 4*scaleY);
      this.patches[6] = new Patch(this.x+60*scaleX, this.y+54*scaleY, 10*scaleX, 10*scaleY);
      this.patches[7] = new Patch(this.x+50*scaleX, this.y+23*scaleY, 4*scaleX, 13*scaleY);
      this.patches[8] = new Patch(this.x+66*scaleX, this.y+36*scaleY, 4*scaleX, 12*scaleY);
      this.patches[9] = new Patch(this.x+70*scaleX, this.y+62*scaleY, 18*scaleX, 4*scaleY);
      this.patches[10] = new Patch(this.x+90*scaleX, this.y+54*scaleY, 10*scaleX,10*scaleY);
      this.patches[11] = new Patch(this.x+102*scaleX, this.y+36*scaleY, 4*scaleX, 16*scaleY);
      this.patches[12] = new Patch(this.x+90*scaleX, this.y+28*scaleY, 10*scaleX, 5*scaleY);
      this.patches[13] = new Patch(this.x+75*scaleX, this.y+16*scaleY, 10*scaleX, 5*scaleY);
    }

  } //End of constructor
  
  
  //*****************************************************************************************************************************
  // METHODS
  //*****************************************************************************************************************************
  
  
  color switchColor(color c) {
    float r = red(c);
    float b = blue(c);
    float g = green(c);
    
    float[] rgbDiff = {0, 0, 0};
    int ind = 0;
    
    for (int i = 0; i < 70; i++) {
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
  }  //End of switchColour
  
  //Draws the store in the Mall Overview
  void drawStores() {
    stroke(0);
    strokeWeight(1);
    
    if (isMainStore) {
      fill(255, 210, 100);
    }
    else {
      fill(233, 212, 145);
    }
    
    rect(x, y, storeWidth, storeHeight);
    
    //Draw layout if we want to
    if (showLayouts) {
      drawStoreLayout(false);     
      drawProductsSmall();
    } // end of if showing layouts
    
    //Patches if selected
    if (drawPatches) {
      for (Patch p : this.patches)
        p.drawMeSmall();
    }
  } //End of drawStores

  //Draws the shelves and checkout counter
  void drawStoreLayout(boolean zoomed){
    fill(this.branding);
    //checkout
    if(this.slot<4){
     layoutRect(91.5, 63, 26, 15, zoomed);
    }
     
    else{
     layoutRect(91.5, 2, 26, 15, zoomed);
    }
     
     //Shelves
     strokeWeight(1);
     fill(137, 87, 55);
     if(this.slot<4){
      layoutRect(0, 15, 12, 50, zoomed);
      layoutRect(36, 30, 12, 30, zoomed);
      layoutRect(72, 30, 12, 20, zoomed);
      layoutRect(18, 0, 40, 12, zoomed);
      layoutRect(62, 0, 40, 12, zoomed);
      layoutRect(108, 15, 12, 35, zoomed);
     }
  
    else{
      layoutRect(0, 15, 12, 50, zoomed);
      layoutRect(36, 20, 12, 30, zoomed);
      layoutRect(72, 30, 12, 20, zoomed);
      layoutRect(18, 68, 40, 12, zoomed);
      layoutRect(62, 68, 40, 12, zoomed);
      layoutRect(108, 30, 12, 35, zoomed);
    } 
  }
  
  //Check whether a point is inside the store's boundaries
  boolean contains(float mx, float my) {
    return mx >= x && mx <= x + storeWidth && my >= y && my <= y + storeHeight;
  }

  //Setting the ranking of one of the store's seven niches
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

  //Add a new product to the store
  void addProduct(String productName, float purchaseCost, float salePrice, int quantity, int[] nicheValues) {
    print("Im being called");
    
    //Stores can have a maximum of 6 products
    if (numberOfProducts < 6) {
      print("Item is made");
      
      //Saves the products information in the corresponding arrays
      productNames[numberOfProducts] = productName;
      purchaseCosts[numberOfProducts] = purchaseCost;
      salePrices[numberOfProducts] = salePrice;
      stock[numberOfProducts] = quantity;
      quantitySold[numberOfProducts] = 0;
      numberOfProducts++;
      
      print("hey i made a new item");
      
      //Create the Product object and add it to the store's product list
      Product newProduct = new Product(productName, purchaseCost, salePrice, quantity, nicheValues, this);
      products.add(newProduct);
      this.niches = Product.getNicheAverage(this.products);
     
    }
  }
 
  //Calculates the total profit earned from one product
  float getProductProfit(int productIndex) {
    if (productIndex < 0 || productIndex >= numberOfProducts) {
      return 0;
    }

    return (salePrices[productIndex] - purchaseCosts[productIndex])* quantitySold[productIndex];
  }

  //Calculates the profit margin of one product as a percentage
  float getProductMargin(int productIndex) {
    if (productIndex < 0 || productIndex >= numberOfProducts || salePrices[productIndex] == 0) {
      return 0;
    }
    
    return ((salePrices[productIndex] - purchaseCosts[productIndex]) / salePrices[productIndex]) * 100;
  }
  
  //Calculates the stores total revenue from all products sold
  void calculateRevenue() {   
    revenue = 0; 
    for (int i = 0; i < numberOfProducts; i++) {
      revenue += salePrices[i] * quantitySold[i];
    }
  }

  //Calculates the total amount the store spent purchasing the product
  void calculateCOGS() {
    costOfGoodsSold = 0;
    for (int i = 0; i < numberOfProducts; i++) {
      costOfGoodsSold += purchaseCosts[i] * quantitySold[i];
    }
  }

  //Calculate the stores net profit
  void calculateNetProfit() {
    calculateRevenue();
    calculateCOGS();
    netProfit = revenue - costOfGoodsSold;
  }

  //Zoomed-in view store has everything multiplied by a factor of 2.5 (468.75 x 250 pixels), and stretches from (15.625, 50) to (484.375, 300)
  void drawInterior() {
    
    background(243, 233, 220);
    
    //Shelves & checkout (non negotiable)
    drawStoreLayout(true);
    
    
    drawProfitPanel();
    this.drawProductsBig();
    
    //Walls
    stroke(0);
    strokeWeight(5);
    //Left wall
    line(zoomInX(this.x), zoomInY(this.y), zoomInX(this.x), zoomInY(this.y+storeHeight));;
    //Right wall
    line(zoomInX(this.x+storeWidth), zoomInY(this.y), zoomInX(this.x+storeWidth), zoomInY(this.y+storeHeight));
    
    if (this.slot < 4) {
      //Top wall
      line(zoomInX(this.x), zoomInY(this.y), zoomInX(this.x+storeWidth), zoomInY(this.y));
      //Bottom walls
      line(zoomInX(this.x), zoomInY(this.y+storeHeight), zoomInX(this.x+45),zoomInY(this.y+storeHeight));
      line(zoomInX(this.x+storeWidth-45), zoomInY(this.y+storeHeight), zoomInX(this.x+storeWidth),zoomInY(this.y+storeHeight));
    }
    else {
      //Bottom Wall
      line(zoomInX(this.x),zoomInY(this.y+storeHeight), zoomInX(this.x+storeWidth),zoomInY(this.y+storeHeight));
      //Top walls
      line(zoomInX(this.x), zoomInY(this.y), zoomInX(this.x+45),zoomInY(this.y));
      line(zoomInX(this.x+storeWidth-45), zoomInY(this.y), zoomInX(this.x+storeWidth),zoomInY(this.y));
    }
    
    //Patches if selected
    if (drawPatches) {
      for (Patch p : this.patches)
       p.drawMeBig();
    }
    
  }  //End of drawInterior
  
  
  void drawWithProducts() {
    background(243, 233, 220);
    
    //Walls
    stroke(0);
    strokeWeight(3);
    //Left wall
    line(wooshInX(this.x), wooshInY(this.y), wooshInX(this.x), wooshInY(this.y+storeHeight));;
    //Right wall
    line(wooshInX(this.x+storeWidth), wooshInY(this.y), wooshInX(this.x+storeWidth), wooshInY(this.y+storeHeight));
    
    if (this.slot < 4) {
      //Top wall
      line(wooshInX(this.x), wooshInY(this.y), wooshInX(this.x+storeWidth), wooshInY(this.y));
      //Bottom walls
      line(wooshInX(this.x), wooshInY(this.y+storeHeight), wooshInX(this.x+45),wooshInY(this.y+storeHeight));
      line(wooshInX(this.x+storeWidth-45), wooshInY(this.y+storeHeight), wooshInX(this.x+storeWidth),wooshInY(this.y+storeHeight));
    }
    else {
      //Bottom Wall
      line(wooshInX(this.x),wooshInY(this.y+storeHeight), wooshInX(this.x+storeWidth),wooshInY(this.y+storeHeight));
      //Top walls
      line(wooshInX(this.x), wooshInY(this.y), wooshInX(this.x+45),wooshInY(this.y));
      line(wooshInX(this.x+storeWidth-45), wooshInY(this.y), wooshInX(this.x+storeWidth),wooshInY(this.y));
    }
    
    
    //Shelves & checkout
    fill(this.branding);
    //checkout
    if(this.slot<4){
     rect(wooshInX(this.x+91.5*scaleX), wooshInY(this.y+63*scaleY), 26*scaleX*2.5, 15*scaleY*2.5);
    }
     
    else{
     rect(wooshInX(this.x+91.5*scaleX), wooshInY(this.y+2*scaleY), 26*scaleX*2.5, 15*scaleY*2.5);
    }
     
     //shelves
     strokeWeight(1);
     fill(137, 87, 55);
     if(this.slot<4){
      rect(wooshInX(this.x+0*scaleX), wooshInY(this.y+15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);
      rect(wooshInX(this.x+36*scaleX), wooshInY(this.y+30*scaleY), 12*scaleX*2.5, 30*scaleY*2.5);
      rect(wooshInX(this.x+72*scaleX), wooshInY(this.y+30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5);
      rect(wooshInX(this.x+18*scaleX), wooshInY(this.y+0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);
      rect(wooshInX(this.x+62*scaleX), wooshInY(this.y+0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);
      rect(wooshInX(this.x+108*scaleX), wooshInY(this.y+15*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);
     }
  
    else{
      rect(wooshInX(this.x+0*scaleX), wooshInY(this.y+15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);
      rect(wooshInX(this.x+36*scaleX), wooshInY(this.y+20*scaleY), 12*scaleX*2.5, 30*scaleY*2.5);
      rect(wooshInX(this.x+72*scaleX), wooshInY(this.y+30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5);
      rect(wooshInX(this.x+18*scaleX), wooshInY(this.y+68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);
      rect(wooshInX(this.x+62*scaleX), wooshInY(this.y+68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);
      rect(wooshInX(this.x+108*scaleX), wooshInY(this.y+30*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);
    }
    
    if (drawPatches) {
      for (Patch p : this.patches)
        p.drawMeMedium();
    }
    
    this.drawProductsMedium();
  } //End of drawWithProducts

  //Displays the financial information of the store  
  void drawProfitPanel() {
    fill(235);
    stroke(80);
    rect(width - 250, 0, 250, height);
  
    fill(0);
    textAlign(LEFT);
    textSize(20);
    text(this.name+" Finances", width - 235, 35);
  
    calculateNetProfit();
    
    textSize(14);
    text("Revenue: $" + nf(revenue, 0, 2), width - 235, 75);
    text("Product Costs: $" + nf(costOfGoodsSold, 0, 2), width - 235, 105);
    text("Net Profit: $" + nf(netProfit, 0, 2), width - 235, 135);
  
    line(width - 235, 155, width - 15, 155);
    
    if (red(this.branding)+blue(this.branding)+green(this.branding) > 390) {
      fill(0);
      stroke(0);
      rect(810,200,150,300);
    }
  
    textSize(17);
    text("PRODUCT INFORMATION", width - 235, 185);
  
    textSize(12);
  
    for (int i = 0; i < numberOfProducts; i++) {
      int productY = 210 + i * 40;
      
      fill(this.products.get(i).shade);
      text(productNames[i], width - 235, productY);
      text("Stock: " + stock[i] + "   Sold: " + quantitySold[i], width - 235, productY + 12);
      text("Profit per item: $" + nf(salePrices[i] - purchaseCosts[i], 0, 2), width - 235, productY + 24);
    }
  }
  
  //Draws products on the shelves in the Mall Overview
  void drawProductsSmall() {
    stroke(150,75,0);
    strokeWeight(3);
    
    //If there is only one product, display it on every shelf
    if (this.products.size() == 1) {
      fill(this.products.get(0).shade);
      
      if(this.slot<4){
        layoutRect(0, 15, 12, 50, false);
        layoutRect(36, 30, 12, 30, false);
        layoutRect(72, 30, 12, 20, false);
        layoutRect(18, 0, 40, 12, false);
        layoutRect(62, 0, 40, 12, false);
        layoutRect(108, 15, 12, 35, false);
       }
  
      else{
        layoutRect(0, 15, 12, 50, false);
        layoutRect(36, 20, 12, 30, false);
        layoutRect(72, 30, 12, 20, false);
        layoutRect(18, 68, 40, 12, false);
        layoutRect(62, 68, 40, 12, false);
        layoutRect(108, 30, 12, 35, false);
      }
    }
    
    //If there are 2 products, assign different shelves to each product
    if (this.products.size() == 2) {
      fill(this.products.get(0).shade);
      if(this.slot<4){
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, false);  //a
        layoutRect(36, 30, 12, 30, false); //b
        fill(this.products.get(1).shade);
        layoutRect(72, 30, 12, 20, false); //f
        fill(this.products.get(0).shade);
        layoutRect(18, 0, 40, 12, false);  //c
        fill(this.products.get(1).shade);
        layoutRect(62, 0, 40, 12, false);  //d
        layoutRect(108, 15, 12, 35, false);//e
       }
  
      else{
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, false);  //a
        layoutRect(36, 20, 12, 30, false); //b
        fill(this.products.get(1).shade);
        layoutRect(72, 30, 12, 20, false); //f
        fill(this.products.get(0).shade);
        layoutRect(18, 68, 40, 12, false); //c
        fill(this.products.get(1).shade);
        layoutRect(62, 68, 40, 12, false); //d
        layoutRect(108, 30, 12, 35, false);//e
      }
    }
    
    //If there are 3 products, assign shelves to each product
    if (this.products.size() == 3) {
      if(this.slot<4){
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, false);  //a
        layoutRect(36, 30, 12, 30, false); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 0, 40, 12, false);  //c
        layoutRect(62, 0, 40, 12, false);  //d
        fill(this.products.get(1).shade);
        layoutRect(108, 15, 12, 35, false);//e
        layoutRect(72, 30, 12, 20, false); //f
        
       }
  
      else{
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, false);  //a
        layoutRect(36, 20, 12, 30, false); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 68, 40, 12, false); //c
        layoutRect(62, 68, 40, 12, false); //d
        fill(this.products.get(1).shade);
        layoutRect(108, 30, 12, 35, false);//e
        layoutRect(72, 30, 12, 20, false); //f
      }
    }
    
    //If there are 4 products, assign shelves each product
    if (this.products.size() == 4) {
      if(this.slot<4){
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, false);  //a
        layoutRect(72, 30, 12, 20, false); //f
        fill(this.products.get(1).shade);
        layoutRect(36, 30, 12, 30, false); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 0, 40, 12, false);  //c
        layoutRect(62, 0, 40, 12, false);  //d
        fill(this.products.get(3).shade);
        layoutRect(108, 15, 12, 35, false);//e
       }
  
      else{
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, false);  //a
        layoutRect(72, 30, 12, 20, false); //f
        fill(this.products.get(1).shade);
        layoutRect(36, 20, 12, 30, false); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 68, 40, 12, false); //c
        layoutRect(62, 68, 40, 12, false); //d
        fill(this.products.get(3).shade);
        layoutRect(108, 30, 12, 35, false);//e
        
      }
    }
    
    //If there are 5 products, assign shelves to each product
    if (this.products.size() == 5) {
      if(this.slot<4){
        fill(this.products.get(4).shade);
        layoutRect(0, 15, 12, 50, false);  //a
        fill(this.products.get(0).shade);
        layoutRect(36, 30, 12, 30, false); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 0, 40, 12, false);  //c
        fill(this.products.get(2).shade);
        layoutRect(62, 0, 40, 12, false);  //d
        fill(this.products.get(1).shade);
        layoutRect(108, 15, 12, 35, false);//e
        fill(this.products.get(3).shade);
        layoutRect(72, 30, 12, 20, false); //f
       }
  
      else{
        fill(this.products.get(4).shade);
        layoutRect(0, 15, 12, 50, false);  //a
        fill(this.products.get(0).shade);
        layoutRect(36, 20, 12, 30, false); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 68, 40, 12, false); //c
        fill(this.products.get(2).shade);
        layoutRect(62, 68, 40, 12, false); //d
        fill(this.products.get(1).shade);
        layoutRect(108, 30, 12, 35, false);//e
        fill(this.products.get(3).shade);
        layoutRect(72, 30, 12, 20, false); //f
      }
    }

    //If there are 6 products, assign shelves to each product
    if (this.products.size() == 6) {
      if(this.slot<4){
        fill(this.products.get(4).shade);
        layoutRect(0, 15, 12, 50, false);  //a
        fill(this.products.get(0).shade);
        layoutRect(36, 30, 12, 30, false); //b
        fill(this.products.get(5).shade);
        layoutRect(18, 0, 40, 12, false);  //c
        fill(this.products.get(2).shade);
        layoutRect(62, 0, 40, 12, false);  //d
        fill(this.products.get(1).shade);
        layoutRect(108, 15, 12, 35, false);//e
        fill(this.products.get(3).shade);
        layoutRect(72, 30, 12, 20, false); //f
       }
  
      else{
        fill(this.products.get(4).shade);
        layoutRect(0, 15, 12, 50, false);  //a
        fill(this.products.get(0).shade);
        layoutRect(36, 20, 12, 30, false); //b
        fill(this.products.get(5).shade);
        layoutRect(18, 68, 40, 12, false); //c
        fill(this.products.get(2).shade);
        layoutRect(62, 68, 40, 12, false); //d
        fill(this.products.get(1).shade);
        layoutRect(108, 30, 12, 35, false);//e
        fill(this.products.get(3).shade);
        layoutRect(72, 30, 12, 20, false); //f
      }
    }
  } //End of drawProductsSmall
  
  //Draw products on the shelves in the medium-sized store view
  void drawProductsMedium() {
    stroke(150, 75, 0);
    strokeWeight(6);
    
    //If there is 1 product, assign shelves to each product
    if (this.products.size() == 1) {
      fill(this.products.get(0).shade);
      if (this.slot < 4) {
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 30*scaleY*2.5);
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);
      }
  
      else {
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 20*scaleY), 12*scaleX*2.5, 30*scaleY*2.5);
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);
      }
    }
    
    //If there are 2 products, assign shelves to each product
    if (this.products.size() == 2) {
      fill(this.products.get(0).shade);
      if (this.slot < 4) {
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);  //a
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 30*scaleY*2.5); //b
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5); //f
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);  //c
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);  //d
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);//e
      }
  
      else {
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);  //a
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 20*scaleY), 12*scaleX*2.5, 30*scaleY*2.5); //b
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5); //f
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5); //c
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5); //d
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);//e
      }
    }
    
    //If there are 3 products, assign shelves to each product
    if (this.products.size() == 3) {
      if (this.slot < 4) {
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);  //a
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 30*scaleY*2.5); //b
        fill(this.products.get(2).shade);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);  //c
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);  //d
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);//e
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5); //f
      }
  
      else {
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);  //a
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 20*scaleY), 12*scaleX*2.5, 30*scaleY*2.5); //b
        fill(this.products.get(2).shade);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5); //c
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5); //d
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);//e
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5); //f
      }
    }
   
    //If there are 4 products, assign shelves to each product
    if (this.products.size() == 4) {
      if (this.slot < 4) {
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);  //a
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5); //f
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 30*scaleY*2.5); //b
        fill(this.products.get(2).shade);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);  //c
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);  //d
        fill(this.products.get(3).shade);
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);//e
      }
  
      else {
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);  //a
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5); //f
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 20*scaleY), 12*scaleX*2.5, 30*scaleY*2.5); //b
        fill(this.products.get(2).shade);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5); //c
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5); //d
        fill(this.products.get(3).shade);
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);//e
      }
    }
    
    //If there are 5 products, assign shelves to each product    
    if (this.products.size() == 5) {
      if (this.slot < 4) {
        fill(this.products.get(4).shade);
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);  //a
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 30*scaleY*2.5); //b
        fill(this.products.get(2).shade);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);  //c
        fill(this.products.get(2).shade);
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);  //d
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);//e
        fill(this.products.get(3).shade);
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5); //f
      }
  
      else {
        fill(this.products.get(4).shade);
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);  //a
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 20*scaleY), 12*scaleX*2.5, 30*scaleY*2.5); //b
        fill(this.products.get(2).shade);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5); //c
        fill(this.products.get(2).shade);
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5); //d
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);//e
        fill(this.products.get(3).shade);
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5); //f
      }
    }

    //If there are 6 products, assign shelves to each product
    if (this.products.size() == 6) {
      if (this.slot < 4) {
        fill(this.products.get(4).shade);
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);  //a
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 30*scaleY*2.5); //b
        fill(this.products.get(5).shade);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);  //c
        fill(this.products.get(2).shade);
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 0*scaleY), 40*scaleX*2.5, 12*scaleY*2.5);  //d
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);//e
        fill(this.products.get(3).shade);
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5); //f
      }
  
      else {
        fill(this.products.get(4).shade);
        rect(wooshInX(this.x + 0*scaleX), wooshInY(this.y + 15*scaleY), 12*scaleX*2.5, 50*scaleY*2.5);  //a
        fill(this.products.get(0).shade);
        rect(wooshInX(this.x + 36*scaleX), wooshInY(this.y + 20*scaleY), 12*scaleX*2.5, 30*scaleY*2.5); //b
        fill(this.products.get(5).shade);
        rect(wooshInX(this.x + 18*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5); //c
        fill(this.products.get(2).shade);
        rect(wooshInX(this.x + 62*scaleX), wooshInY(this.y + 68*scaleY), 40*scaleX*2.5, 12*scaleY*2.5); //d
        fill(this.products.get(1).shade);
        rect(wooshInX(this.x + 108*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 35*scaleY*2.5);//e
        fill(this.products.get(3).shade);
        rect(wooshInX(this.x + 72*scaleX), wooshInY(this.y + 30*scaleY), 12*scaleX*2.5, 20*scaleY*2.5); //f
      }
    }
  } //End of drawProductsMedium
  
  //Draw products on the shelves in the large-sized store view
  void drawProductsBig() {
    stroke(150,75,0);
    strokeWeight(9);
    
    //If there is 1 product, display it on every shelf
    if (this.products.size() == 1) {
      fill(this.products.get(0).shade);
      if(this.slot<4){
        layoutRect(0, 15, 12, 50, true);
        layoutRect(36, 30, 12, 30, true);
        layoutRect(72, 30, 12, 20, true);
        layoutRect(18, 0, 40, 12, true);
        layoutRect(62, 0, 40, 12, true);
        layoutRect(108, 15, 12, 35, true);
       }
  
      else{
        layoutRect(0, 15, 12, 50, true);
        layoutRect(36, 20, 12, 30, true);
        layoutRect(72, 30, 12, 20, true);
        layoutRect(18, 68, 40, 12, true);
        layoutRect(62, 68, 40, 12, true);
        layoutRect(108, 30, 12, 35, true);
      }
    }
    
    //If there are 2 products, assign shelves to each product
    if (this.products.size() == 2) {
      fill(this.products.get(0).shade);
      if(this.slot<4){
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, true);  //a
        layoutRect(36, 30, 12, 30, true); //b
        fill(this.products.get(1).shade);
        layoutRect(72, 30, 12, 20, true); //f
        fill(this.products.get(0).shade);
        layoutRect(18, 0, 40, 12, true);  //c
        fill(this.products.get(1).shade);
        layoutRect(62, 0, 40, 12, true);  //d
        layoutRect(108, 15, 12, 35, true);//e
       }
  
      else{
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, true);  //a
        layoutRect(36, 20, 12, 30, true); //b
        fill(this.products.get(1).shade);
        layoutRect(72, 30, 12, 20, true); //f
        fill(this.products.get(0).shade);
        layoutRect(18, 68, 40, 12, true); //c
        fill(this.products.get(1).shade);
        layoutRect(62, 68, 40, 12, true); //d
        layoutRect(108, 30, 12, 35, true);//e
      }
    }
    
    //If there are 3 products, assign shelves to each product
    if (this.products.size() == 3) {
      if(this.slot<4){
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, true);  //a
        layoutRect(36, 30, 12, 30, true); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 0, 40, 12, true);  //c
        layoutRect(62, 0, 40, 12, true);  //d
        fill(this.products.get(1).shade);
        layoutRect(108, 15, 12, 35, true);//e
        layoutRect(72, 30, 12, 20, true); //f
       }
  
      else{
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, true);  //a
        layoutRect(36, 20, 12, 30, true); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 68, 40, 12, true); //c
        layoutRect(62, 68, 40, 12, true); //d
        fill(this.products.get(1).shade);
        layoutRect(108, 30, 12, 35, true);//e
        layoutRect(72, 30, 12, 20, true); //f
      }
    }
    
    //If there are 4 products, assign shelves to each product
    if (this.products.size() == 4) {
      if(this.slot<4){
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, true);  //a
        layoutRect(72, 30, 12, 20, true); //f
        fill(this.products.get(1).shade);
        layoutRect(36, 30, 12, 30, true); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 0, 40, 12, true);  //c
        layoutRect(62, 0, 40, 12, true);  //d
        fill(this.products.get(3).shade);
        layoutRect(108, 15, 12, 35, true);//e 
       }
  
      else{
        fill(this.products.get(0).shade);
        layoutRect(0, 15, 12, 50, true);  //a
        layoutRect(72, 30, 12, 20, true); //f
        fill(this.products.get(1).shade);
        layoutRect(36, 20, 12, 30, true); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 68, 40, 12, true); //c
        layoutRect(62, 68, 40, 12, true); //d
        fill(this.products.get(3).shade);
        layoutRect(108, 30, 12, 35, true);//e
      }
    }

     //If there are 5 products, assign shelves to each product
    if (this.products.size() == 5) {
      if(this.slot<4){
        fill(this.products.get(4).shade);
        layoutRect(0, 15, 12, 50, true);  //a
        fill(this.products.get(0).shade);
        layoutRect(36, 30, 12, 30, true); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 0, 40, 12, true);  //c
        fill(this.products.get(2).shade);
        layoutRect(62, 0, 40, 12, true);  //d
        fill(this.products.get(1).shade);
        layoutRect(108, 15, 12, 35, true);//e
        fill(this.products.get(3).shade);
        layoutRect(72, 30, 12, 20, true); //f
       }
  
      else{
        fill(this.products.get(4).shade);
        layoutRect(0, 15, 12, 50, true);  //a
        fill(this.products.get(0).shade);
        layoutRect(36, 20, 12, 30, true); //b
        fill(this.products.get(2).shade);
        layoutRect(18, 68, 40, 12, true); //c
        fill(this.products.get(2).shade);
        layoutRect(62, 68, 40, 12, true); //d
        fill(this.products.get(1).shade);
        layoutRect(108, 30, 12, 35, true);//e
        fill(this.products.get(3).shade);
        layoutRect(72, 30, 12, 20, true); //f
      }
    }
 
    //If there are 6 products, assign shelves to each product
    if (this.products.size() == 6) {
      if(this.slot<4){
        fill(this.products.get(4).shade);
        layoutRect(0, 15, 12, 50, true);  //a
        fill(this.products.get(0).shade);
        layoutRect(36, 30, 12, 30, true); //b
        fill(this.products.get(5).shade);
        layoutRect(18, 0, 40, 12, true);  //c
        fill(this.products.get(2).shade);
        layoutRect(62, 0, 40, 12, true);  //d
        fill(this.products.get(1).shade);
        layoutRect(108, 15, 12, 35, true);//e
        fill(this.products.get(3).shade);
        layoutRect(72, 30, 12, 20, true); //f
       }
  
      else{
        fill(this.products.get(4).shade);
        layoutRect(0, 15, 12, 50, true);  //a
        fill(this.products.get(0).shade);
        layoutRect(36, 20, 12, 30, true); //b
        fill(this.products.get(5).shade);
        layoutRect(18, 68, 40, 12, true); //c
        fill(this.products.get(2).shade);
        layoutRect(62, 68, 40, 12, true); //d
        fill(this.products.get(1).shade);
        layoutRect(108, 30, 12, 35, true);//e
        fill(this.products.get(3).shade);
        layoutRect(72, 30, 12, 20, true); //f
      }
    }
  } //End of drawProductsBig
 
  //Draws a rectangle inside the store (such as a shelf or counter), using the same relative
  //positions and dimensions in both the regular and zoomed-in views
  void layoutRect(float rx, float ry, float rw, float rh, boolean zoomed){
    if (zoomed){
     rect(zoomInX(this.x+rx*scaleX), zoomInY(this.y+ry*scaleY), rw*scaleX*4, rh*scaleY*4); 
    }
     
    else{
      rect(this.x+rx*scaleX, this.y+ry*scaleY, rw*scaleX, rh*scaleY); 
    }    
  }  //End of layoutRect
} //End of class

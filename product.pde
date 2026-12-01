class Product {
  //Fields
  String name;
  float purchaseCost;
  float sellPrice;
  int initialStock; //Decided by user
  int[] niches; //0-6; covers 7 niches (Change if needed)
  
  //Constructor
  Product(String name, float purchaseCost, float sellPrice, int initialStock, int[] nicheValues) {
    this.name = name;
    this.purchaseCost = purchaseCost;
    this.sellPrice = sellPrice;
    this.initialStock = initialStock;
    
    //Carrying over niches from gui to product
    this.niches = new int[nicheValues.length];
    
    for(int i = 0; i < nicheValues.length; i++) {
      this.niches[i] = nicheValues[i];
      println("Value:", nicheValues[i]);
    }    
  }
  
  //Methods  
  float getNicheValues(int values) {
    return this.niches[values];
  }
  
  void drawMe(float x, float y) {
    fill(0);
    textSize(10);
    text(name, x, y);
  }
}

static class Product {
  //Fields
  String name;
  float purchaseCost;
  float sellPrice;
  int initialStock; //Decided by user
  int currentStock; //Used to actaully track product stock
  int[] niches; //0-6; covers 7 niches (Change if needed)
  Store brand;
  color shade;
  
  //Constructor
  Product(String name, float purchaseCost, float sellPrice, int initialStock, int[] nicheValues, Store brand) {
    this.name = name;
    this.purchaseCost = purchaseCost;
    this.sellPrice = sellPrice;
    this.initialStock = initialStock;
    this.currentStock = initialStock;
    this.brand = brand; //Finds which store product is being created in
    this.shade = this.brand.switchColor(this.brand.branding);
    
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
  
  
  static int[] getNicheAverage(ArrayList<Product> products) {
    int[] nicheAverage = new int[7];
    
    for(int i = 0; i < 7; i++) { //Goes through all the niches
      float nicheValue = 0;
      
      for(Product category : products) {
        nicheValue += category.getNicheValues(i);
      }      
      
      nicheAverage[i] = int(nicheValue / products.size());
    }
    
    return nicheAverage;
  }
  
  
  
               
}

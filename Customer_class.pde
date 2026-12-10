class Customer {
  
  
  //-------------------------------------------------------------------------------------------------------------------
  //
  // FIELDS
  //
  //-------------------------------------------------------------------------------------------------------------------
  
  //Characteristics
  String name;
  int age;
  float income;
  float[] interests;
  float responsibility;             // 0-100, abstains from this percentage of potential purchases
  float timeLeft;
  
  //Movement
  float x,y;
  PVector vel;
  float speed;  //.4 to .7
  ArrayList<PVector> destinations;  // z-value of 1 means leavin gthe mall. z-value of 2 means stop to inspect product
  ArrayList<Store> preferences;     // A store is only removed once we've reached the end of it
  PVector oldDest;
  int freeze;
  
  //Shopping
  Store currentStore;
  ArrayList<Product> cart;
  ArrayList<Product> purchased;
  ArrayList<Store> bought;
  float remainingBudget;
  
  
  
  //-------------------------------------------------------------------------------------------------------------------
  //
  // CONSTRUCTOR
  //
  //-------------------------------------------------------------------------------------------------------------------
  Customer(String n, int a, float inc, float r, float eks, float why, float[] interests) {
    this.name = n;
    this.age = a;
    this.income = inc;
    this.responsibility = r; 
    
    this.x = eks;
    this.y = why;
    this.vel = new PVector(0,0);
    this.speed = random(0.4,0.7); 
    this.destinations = new ArrayList<PVector>();
    
    this.timeLeft = round(random(6000,7200)); //Number of frames they have, corresponds to 100-120 seconds
    
    this.interests = interests;
    
    this.cart = new ArrayList<Product>();
    this.purchased = new ArrayList<Product>();
    this.bought = new ArrayList<Store>();
    this.remainingBudget = (this.income / 100) * (1 - (this.responsibility/200));
    
    
    //Evaluate stores to create preferences
    this.preferences = new ArrayList<Store>();
    int[] scores = {0,0,0,0,0,0,0,0};
    
    for (int i = 0; i < 8; i++) {   //Fill in scores by evaluating each store individually
      scores[i] = this.evaluateStore(allStores[i]);
    }
    
    
    for (int i = 0; i<8; i++) {  //Bro I actually hate processing so much. There is no indexOf for arrays, so I have to manually code it
      
      int indexOfHighestRemainingScore = -1;
      int highestScoreSoFar = 0;
      
      for (int j = 0; j<8; j++) {   //Grab the index of highest score
        int score = scores[j];
        if (score > highestScoreSoFar) {
          highestScoreSoFar = score;
          indexOfHighestRemainingScore = j;
        }
      }
      
      if (indexOfHighestRemainingScore != -1) { //Prevents trying to access array -1
        scores[indexOfHighestRemainingScore] = 0; //Essentially removes it from the array
        this.preferences.add(allStores[indexOfHighestRemainingScore]);
      }
    }
    
    //Set an initial destination and velocity to the mouth of the first store
    float wye = 0;
    if (this.preferences.get(0).slot < 4)
      wye = 100;
    else
      wye = this.preferences.get(0).y;
    
    this.destinations.add(new PVector(random(this.preferences.get(0).x+50*this.preferences.get(0).scaleX, this.preferences.get(0).x+70*this.preferences.get(0).scaleX), random(120,180))); //Go to some point near the store first so we don't stick to walls.
    this.destinations.add(new PVector(random(this.preferences.get(0).x+50*this.preferences.get(0).scaleX, this.preferences.get(0).x+70*this.preferences.get(0).scaleX), wye)); // Go to door of store
    
    this.vel = PVector.sub(this.destinations.get(0), new PVector(this.x,this.y));
    this.vel.setMag(this.speed);
    
  } //End of constructor
  
  
  
  
  
  
  //-------------------------------------------------------------------------------------------------------------------
  //
  // METHODS
  //
  //-------------------------------------------------------------------------------------------------------------------
  
  int evaluateStore(Store s) {  //Outputs a value between 0 and 500. The high the value, the more the custoemr likes the store
    int total = 0;
    for (int i = 0; i < this.interests.length; i++) {
      total += this.interests[i]*s.niches[i];
    }
    return total;
  }
  
  
  boolean evaluateProduct(Product p) {   //Do we buy this product or not?
    if (p == null || p.brand == null) { //Prevent considering items that don't exist
      return false;
    }
    
    int prodIndex = p.brand.products.indexOf(p);
    if (prodIndex == -1) { //Avoid considering items that are out of stock
      return false;
    }
    
    float actualBudget = this.remainingBudget;
    
    for (Product item : this.cart) {
      actualBudget -= item.sellPrice;
    }
    
    int score = 0;
    float randomness = random(0,100);
    
    if (p.sellPrice > actualBudget) 
      score -= 999999;   //Don't buy if too expensive
    
    for (int i = 0; i < 7; i++) //Interest resonation
      score += p.niches[i]*this.interests[i];
    
    return ((randomness <= this.responsibility) && score > 50);
  }
  
  
  
  void purchase(Product p) {
    int prodIndex = p.brand.products.indexOf(p);
    if (prodIndex == -1 || p.brand.stock[prodIndex] <= 0 || p.currentStock <= 0) {
      return; //No buying stockless items
    }
   
    this.purchased.add(p);
    this.remainingBudget -= p.sellPrice;
    
    p.currentStock--;
    p.brand.stock[prodIndex]--;
    p.brand.quantitySold[prodIndex]++;
    
    p.brand.revenue += p.sellPrice;
    p.brand.costOfGoodsSold += p.purchaseCost;
    p.brand.netProfit += p.sellPrice-p.purchaseCost;
    p.brand.inBank += p.sellPrice-p.purchaseCost;
  }
  
  
  Product findProduct() {  //Find out which product we're currently looking at. Runs inside move.
    Product output = null;
    int ourPatchIndex = -1;
    
    if (this.currentStore == null)
      println("Not in a store. ");
    
    else if (this.freeze == 0)
      println("Haven't stopped yet. ");
    
    
    else {
      
      //Find which patch we're in
      for (int i = 0; i < this.currentStore.patches.length; i++) {
        if (this.currentStore.patches[i].contains(this.x,this.y)) {
          ourPatchIndex = i;
          break;
        }
      } //End of finding ourPatchIndex
      
      if (ourPatchIndex == -1)
        println("ourPatchIndex is -1");
      
      
      //See which product corresponds to our patch depending on variety of store
      
      if (this.currentStore.products.size() == 1)
        output = this.currentStore.products.get(0);
      
      if (this.currentStore.products.size() == 2) {
        if (ourPatchIndex == 2 || ourPatchIndex == 3 || ourPatchIndex == 5 || ourPatchIndex == 7)
          output = this.currentStore.products.get(0);
        else if (ourPatchIndex == 8 || ourPatchIndex == 9 || ourPatchIndex == 11)
          output = this.currentStore.products.get(1);
      }
      
      if (this.currentStore.products.size() == 3) {
        if (ourPatchIndex == 2 || ourPatchIndex == 3 || ourPatchIndex == 7)
          output = this.currentStore.products.get(0);
        else if (ourPatchIndex == 8 || ourPatchIndex == 11)
          output = this.currentStore.products.get(1);
        else if (ourPatchIndex == 5 || ourPatchIndex == 9)
          output = this.currentStore.products.get(2);
      }
      
      if (this.currentStore.products.size() == 4) {
        if (ourPatchIndex == 2 || ourPatchIndex == 8)
          output = this.currentStore.products.get(0);
        else if (ourPatchIndex == 3 || ourPatchIndex == 7)
          output = this.currentStore.products.get(1);
        else if (ourPatchIndex == 5 || ourPatchIndex == 9)
          output = this.currentStore.products.get(2);
        else if (ourPatchIndex == 11)
          output = this.currentStore.products.get(3);
      }
      
      if (this.currentStore.products.size() == 5) {
        if (ourPatchIndex == 3 || ourPatchIndex == 7)
          output = this.currentStore.products.get(0);
        else if (ourPatchIndex == 11)
          output = this.currentStore.products.get(1);
        else if (ourPatchIndex == 5 || ourPatchIndex == 9)
          output = this.currentStore.products.get(2);
        else if (ourPatchIndex == 8)
          output = this.currentStore.products.get(3);
        else if (ourPatchIndex == 2)
          output = this.currentStore.products.get(4);
      }
      
      
      if (this.currentStore.products.size() == 6) {
        if (ourPatchIndex == 3 || ourPatchIndex == 7)
          output = this.currentStore.products.get(0);
        else if (ourPatchIndex == 11)
          output = this.currentStore.products.get(1);
        else if (ourPatchIndex == 9)
          output = this.currentStore.products.get(2);
        else if (ourPatchIndex == 8)
          output = this.currentStore.products.get(3);
        else if (ourPatchIndex == 2)
          output = this.currentStore.products.get(4);
        else if (ourPatchIndex == 5)
          output = this.currentStore.products.get(5);
      }
      
      
    }  //End of else (finding output)
    
    
    if (output == null)
      println("Couldn't find output.");
    
    return output;
    
  } //End of findProduct
  
  
  
  void determinePath(Store s) {   //Fills in our destinations with a path to move through the store
    ArrayList<PVector> newDests = new ArrayList<PVector>();  //Make a temporary ArrayList to store points
  
    if (this.timeLeft < 2400) {  //Customer is in a hurry. 0, 6, 10, and 12 are our checkpoint patches
      //Fill newdests with zero vectors
      for (int i = 0; i<8; i++)
        newDests.add(new PVector(0,0));
      
      //Put in checkpoints
      newDests.get(0).set(s.patches[0].getRandomPoint());
      newDests.get(3).set(s.patches[6].getRandomPoint());
      newDests.get(5).set(s.patches[10].getRandomPoint());
      newDests.get(7).set(s.patches[12].getRandomPoint());
      
      //Hit patch 7 no matter what
      newDests.get(1).set(s.patches[7].getRandomPoint());  newDests.get(1).z = 2;   //The z-value of 2 is so that they no to stop when they arrive there
  
      //Hit patch 8 if store sells 2 or more products
      if (s.products.size() >= 2) {
        newDests.get(2).set(s.patches[8].getRandomPoint());   
        newDests.get(2).z = 2;
      }
  
      //Hit patch 9 if store sells 3 or more products
      if (s.products.size() >= 3) {
        newDests.get(4).set(s.patches[9].getRandomPoint());
        newDests.get(4).z = 2;
      }
  
      //Hit patch 11 if store sells 4 or more products
      if (s.products.size() >= 4) {
        newDests.get(6).set(s.patches[11].getRandomPoint());   
        newDests.get(6).z = 2;
      }
        
    }  //End of small path code
  
  
  
    else {  //Customer has lots of time. 0, 1, 4, 6, 10, and 12 are our checkpoints
      //Fill newdests with zero vectors
      for (int i = 0; i<12; i++)
        newDests.add(new PVector(0,0));
      
      //Put in checkpoints
      newDests.get(0).set(s.patches[0].getRandomPoint());
      newDests.get(1).set(s.patches[1].getRandomPoint());
      newDests.get(4).set(s.patches[4].getRandomPoint());
      newDests.get(6).set(s.patches[6].getRandomPoint());
      newDests.get(8).set(s.patches[10].getRandomPoint());
      newDests.get(10).set(s.patches[12].getRandomPoint());
      
      
      //Different points for different degreees of product variety
      
      if (s.products.size() == 1) { //Patch 2 only
        newDests.get(2).set(s.patches[2].getRandomPoint());
        newDests.get(2).z = 2;
      }
      
      
      if (s.products.size() == 2) {  //Patches 3 & 11
        newDests.get(3).set(s.patches[3].getRandomPoint());
        newDests.get(9).set(s.patches[11].getRandomPoint());
        
        newDests.get(3).z = 2;
        newDests.get(9).z = 2;
      }
      
      
      if (s.products.size() == 3) { //Patches 2, 5, & 11
        newDests.get(2).set(s.patches[2].getRandomPoint());
        newDests.get(5).set(s.patches[5].getRandomPoint());
        newDests.get(9).set(s.patches[11].getRandomPoint());
        
        newDests.get(2).z = 2;
        newDests.get(5).z = 2;
        newDests.get(9).z = 2;
      }
      
      
      if (s.products.size() == 4) { //Patches 2, 3, 9, & 11
        newDests.get(2).set(s.patches[2].getRandomPoint());
        newDests.get(3).set(s.patches[3].getRandomPoint());
        newDests.get(7).set(s.patches[9].getRandomPoint());
        newDests.get(9).set(s.patches[11].getRandomPoint());
        
        newDests.get(2).z = 2;
        newDests.get(3).z = 2;
        newDests.get(7).z = 2;
        newDests.get(9).z = 2;
      }
      
      
      if (s.products.size() == 5) {  //Patches 2, 3, 5, & 11
        newDests.get(2).set(s.patches[2].getRandomPoint());
        newDests.get(3).set(s.patches[3].getRandomPoint());
        newDests.get(5).set(s.patches[5].getRandomPoint());
        newDests.get(9).set(s.patches[11].getRandomPoint());
        
        newDests.get(2).z = 2;
        newDests.get(3).z = 2;
        newDests.get(5).z = 2;
        newDests.get(9).z = 2;
      }
      
      
      if (s.products.size() == 6) {  //Patches 2, 3, 5, 9, 11
        newDests.get(2).set(s.patches[2].getRandomPoint());
        newDests.get(3).set(s.patches[3].getRandomPoint());
        newDests.get(5).set(s.patches[5].getRandomPoint());
        newDests.get(7).set(s.patches[9].getRandomPoint());
        newDests.get(9).set(s.patches[11].getRandomPoint());
        
        newDests.get(2).z = 2;
        newDests.get(3).z = 2;
        newDests.get(5).z = 2;
        newDests.get(7).z = 2;
        newDests.get(9).z = 2;
      }
      
    } //End of big path code
    
    
    
    //Add all nonzero vectors to the end of our existing arraylist of destinations
    for (PVector v : newDests) {
      if (v.x != 0 || v.y != 0)
        this.destinations.add(v);
    }
  
  } //End of determinePath

  
  
  //3 different drawMe methods
  
  void drawMeSmall() {
    fill(255,0,0);
    strokeWeight(1);
    stroke(0);
    circle(this.x,this.y,6);
    this.drawBagsSmall();
  }
  
  void drawMeMedium() {
    fill (255,0,0);
    strokeWeight(2);
    circle(wooshInX(this.x),wooshInY(this.y),15);
    this.drawBagsMedium();
  }
  
  void drawMeBig() {
    fill(255,0,0);
    strokeWeight(2.5);
    stroke(0);
    circle(zoomInX(this.x), zoomInY(this.y), 24);
    this.drawBagsBig();
  }
  
  
  //Drawing the shopping bags (3 mtehods once again)
  void drawBagsSmall() {
    float increment = TAU/this.bought.size();
    
    for (int i = 0; i< this.bought.size(); i++) {
      
      float theta = increment*i;
      
      noFill();
      stroke(0);
      strokeWeight(1);
      circle(this.x+4.625*cos(theta), this.y+4.625*sin(theta), 3.25);
      
      strokeWeight(0.25);
      fill(this.bought.get(i).branding);
      beginShape();
      vertex(this.x+4*cos(theta)+1.5*cos(theta+PI/2), this.y+4*sin(theta)+1.5*sin(theta+PI/2));
      vertex(this.x+4*cos(theta)-1.5*cos(theta+PI/2), this.y+4*sin(theta)-1.5*sin(theta+PI/2));
      vertex(this.x+6.5*cos(theta)-2*cos(theta+PI/2), this.y+6.5*sin(theta)-2*sin(theta+PI/2));
      vertex(this.x+6.5*cos(theta)+2*cos(theta+PI/2), this.y+6.5*sin(theta)+2*sin(theta+PI/2));
      endShape(CLOSE);
      
    }
  }
  
  
  
  void drawBagsMedium() {
    float increment = TAU/this.bought.size();
    
    for (int i = 0; i< this.bought.size(); i++) {
      
      float theta = increment*i;
      
      noFill();
      stroke(0);
      strokeWeight(1);
      circle(wooshInX(this.x)+2.5*4.625*cos(theta), wooshInY(this.y)+2.5*4.625*sin(theta), 2.5*3.25);
      
      strokeWeight(1);
      fill(this.bought.get(i).branding);
      beginShape();
      vertex(wooshInX(this.x)+2.5*4*cos(theta)+2.5*1.5*cos(theta+PI/2), wooshInY(this.y)+2.5*4*sin(theta)+2.5*1.5*sin(theta+PI/2));
      vertex(wooshInX(this.x)+2.5*4*cos(theta)-2.5*1.5*cos(theta+PI/2), wooshInY(this.y)+2.5*4*sin(theta)-2.5*1.5*sin(theta+PI/2));
      vertex(wooshInX(this.x)+2.5*6.5*cos(theta)-2.5*2*cos(theta+PI/2), wooshInY(this.y)+2.5*6.5*sin(theta)-2.5*2*sin(theta+PI/2));
      vertex(wooshInX(this.x)+2.5*6.5*cos(theta)+2*2.5*cos(theta+PI/2), wooshInY(this.y)+2.5*6.5*sin(theta)+2.5*2*sin(theta+PI/2));
      endShape(CLOSE);
      
    }
    
  }
  
  
  
  void drawBagsBig() {
    float increment = TAU/this.bought.size();
    
    for (int i = 0; i< this.bought.size(); i++) {
      
      float theta = increment*i;
      
      noFill();
      stroke(0);
      strokeWeight(3);
      circle(zoomInX(this.x)+4*4.625*cos(theta), zoomInY(this.y)+4*4.625*sin(theta), 4*3.25);
      
      strokeWeight(1);
      fill(this.bought.get(i).branding);
      beginShape();
      vertex(zoomInX(this.x)+4*4*cos(theta)+4*1.5*cos(theta+PI/2), zoomInY(this.y)+4*4*sin(theta)+4*1.5*sin(theta+PI/2));
      vertex(zoomInX(this.x)+4*4*cos(theta)-4*1.5*cos(theta+PI/2), zoomInY(this.y)+4*4*sin(theta)-4*1.5*sin(theta+PI/2));
      vertex(zoomInX(this.x)+4*6.5*cos(theta)-4*2*cos(theta+PI/2), zoomInY(this.y)+4*6.5*sin(theta)-4*2*sin(theta+PI/2));
      vertex(zoomInX(this.x)+4*6.5*cos(theta)+2*4*cos(theta+PI/2), zoomInY(this.y)+4*6.5*sin(theta)+4*2*sin(theta+PI/2));
      endShape(CLOSE);
      
    }
    
  }
  
  
  
  void move() {
    
    if (this.destinations.size() > 0 && dist(this.x,this.y,this.destinations.get(0).x,this.destinations.get(0).y) < 0.8) {  //We've arrived at the destination at index 0
      
      oldDest = this.destinations.get(0);
      this.destinations.remove(oldDest);
      
      if (oldDest.z == 1)  // z-coordinate of 1 means we're leaving the mall
        allCustomers.remove(this);
        
      
      else {  //We are staying in the mall!
        
        if (oldDest.z == 2)  //If the point we just arrived at is a non-checkpoint patch point, we stop for 2 seconds to check out the product on the shelf
          this.freeze = 120;
          
        if (oldDest.z == 3)  //We just arrived at the checkout counter
          this.freeze = 60;
        
        
        
        //Setting new destinations if we have to
        if (this.destinations.size() == 0) {
        
          //We've just arrived at the mouth of a store and are about to enter
          if (this.preferences.size() > 0 && this.currentStore == null) {    
            this.currentStore = this.preferences.get(0);
            this.determinePath(this.preferences.get(0));
          }
          
          
          //We've reached patch 12 of a store. Go to checkout counter if we have stuff in cart, or directly exit the store
          else if (this.currentStore.patches[12].contains(this.x,this.y)) {
            
            //println("Reached patch 12. Cart size:", this.cart.size() );
            
            float wye;
            if (this.cart.size() > 0) {   //Go to checkout
              if (this.currentStore.slot < 4)
                wye = this.currentStore.y + 57*this.currentStore.scaleY;
              else
                wye = this.currentStore.y + 20*this.currentStore.scaleY;
              this.destinations.add(new PVector(this.currentStore.x + (95.5 + 8*round(random(-0.4,2.4)))*this.currentStore.scaleX, wye, 3));
            }
            
            //Add the following destinations no matter what
            this.destinations.add(this.currentStore.patches[13].getRandomPoint());
            
            float why;
            if (this.currentStore.slot < 4)
              why = 100;
            else
              why = this.currentStore.y;
            this.destinations.add(new PVector(random(this.currentStore.x+50*this.currentStore.scaleX, this.currentStore.x+70*this.currentStore.scaleX), why));
            
          }
          
          //We've reached the end of a store. Time to set out towards the next one
          else if (this.preferences.size() > 1) {   //We will have a currentStore
            this.preferences.remove(this.preferences.get(0));
            this.currentStore = null;
            
            this.destinations.add(new PVector(this.x, random(120,180)));  //Navigate to the middle of the mall so we don't stick to walls
            
            //Add destination to the mouth of the store
            float why = 0;
            if (this.preferences.get(0).slot < 4)
              why = 100;
            else
              why = this.preferences.get(0).y;
            this.destinations.add(new PVector(random(this.preferences.get(0).x+50*this.preferences.get(0).scaleX, this.preferences.get(0).x+70*this.preferences.get(0).scaleX), why));
          }
          
          
          //We've reached the end of the last store
          else if (this.preferences.size() == 1) {  
            if (this.x >= 250)
              this.destinations.add(new PVector(750,random(100,200),1));
            else
              this.destinations.add(new PVector(0,random(100,200),1));
          }
          
        } //End of setting new destinations
        
        

        //Update velocity
        this.vel = PVector.sub(this.destinations.get(0), new PVector(this.x,this.y));
        this.vel.setMag(this.speed);
        
      } //End of if we remain in the mall
    } //End of if we've arrived at our destination
      
    
    
    //Execute motion
    if (this.freeze > 0)
      this.freeze--;
    
    else {
      this.x += this.vel.x;
      this.y += this.vel.y;
    }
    
    
    if (this.freeze == 1) {  //Execute commands if we are about to "thaw"
      
      if (oldDest.z == 2) {
        //println("inspecting product");
        if (this.findProduct() != null && this.evaluateProduct(this.findProduct())) {
          this.cart.add(this.findProduct()); 
          //println("added product to cart. cart size:", this.cart.size());
        }
      }
      
      if (oldDest.z == 3) {
        int purchaseAmount = 0;
        
        for (Product p : this.cart) {
          int prePurchaseAmount = this.purchased.size(); //Checks to see if a product has actually been purchased or not
          this.purchase(p); 
          if (this.purchased.size() > prePurchaseAmount) {
            purchaseAmount++;
            //println("just made a purchase. I've made", this.purchased.size(), "purchases so far.");
          }
        }
        
        if (purchaseAmount > 0) {
          this.bought.add(this.currentStore);
        }
        this.cart = new ArrayList<Product>();  //Wipe cart
      }
      
    }  //End of thaw commands
    
  } // End of move
  
  
  
  
  
  
  
  
} //End of customer class

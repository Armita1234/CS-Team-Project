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
  int[] interests;
  float responsibility;
  float timeLeft;
  
  //Movement
  float x,y;
  PVector vel;
  float speed;  //.4 to .7
  ArrayList<PVector> destinations;  // z-value of 1 means leavin gthe mall. z-value of 2 means stop to inspect product
  ArrayList<Store> preferences;     // A store is only removed once we've reached the end of it
  int freeze;
  
  Store currentStore;
  
  
  
  //-------------------------------------------------------------------------------------------------------------------
  //
  // CONSTRUCTOR
  //
  //-------------------------------------------------------------------------------------------------------------------
  Customer(String n, int a, float inc, float r, float eks, float why, int i1, int i2, int i3, int i4, int i5, int i6, int i7) {
    this.name = n;
    this.age = a;
    this.income = inc;
    this.responsibility = r; // 20-80, abstains from this percentage of potential purchases
    
    this.x = eks;
    this.y = why;
    this.vel = new PVector(0,0);
    this.speed = random(0.4,0.7);
    this.destinations = new ArrayList<PVector>();
    
    this.timeLeft = round(random(12000,30000)); //Number of frames they have, corresponds to 200-500 seconds
    
    this.interests = new int[7];
    this.interests[0] = i1;
    this.interests[1] = i2;
    this.interests[2] = i3;
    this.interests[3] = i4;
    this.interests[4] = i5;
    this.interests[5] = i6;
    this.interests[6] = i7;
    
    
    //Evaluate stores to create preferences
    this.preferences = new ArrayList<Store>();
    int[] scores = {0,0,0,0,0,0,0,0};
    
    for (int i = 0; i < 8; i++) {   //Fill in scores by evaluating each store individually
      scores[i] = this.evaluate(allStores[i]);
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
      scores[indexOfHighestRemainingScore] = 0; //Essentially removes it from the array
      this.preferences.add(allStores[indexOfHighestRemainingScore]);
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
  
  int evaluate(Store s) {  //Outputs a value between 0 and 500. The high the value, the more the custoemr likes the store
    int total = 0;
    for (int i = 0; i < this.interests.length; i++) {
      total += this.interests[i]*s.niches[i];
    }
    return total;
  }
  
  
  
  
  void determinePath(Store s) {   //Fills in our destinations with a path to move through the store
    ArrayList<PVector> newDests = new ArrayList<PVector>();  //Make a temporary ArrayList to store points
  
    if (this.timeLeft < 100) {  //Customer is in a hurry. 0, 6, 10, and 12 are our checkpoint patches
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
      if (s.products.size() >= 2)
        newDests.get(2).set(s.patches[8].getRandomPoint());   newDests.get(2).z = 2;
  
      //Hit patch 9 if store sells 3 or more products
      if (s.products.size() >= 3)
        newDests.get(4).set(s.patches[9].getRandomPoint());   newDests.get(4).z = 2;
  
      //Hit patch 11 if store sells 4 or more products
      if (s.products.size() >= 4)
        newDests.get(6).set(s.patches[11].getRandomPoint());   newDests.get(6).z = 2;
        
    }  //End of small path code
  
  
  
    else {  //Customer has lots of time. 0, 1, 4, 6, 10, and 12 ar out checkpoints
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
        newDests.get(11).z = 2;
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
        newDests.get(9).z = 2;
        newDests.get(11).z = 2;
      }
      
    } //End of big path code
    
    
    
    //Add all nonzero vectors to the end of our existing arraylist of destinations
    for (PVector v : newDests) {
      if (v.x != 0 || v.y != 0)
        this.destinations.add(v);
    }
    
    
    //******************************************************************************************************************************
    // DELETE THESE LINES ONCE WE FIGURE OUT HOW TO MAKE CUSTOMERS CHECKOUT
    //******************************************************************************************************************************
    float why = 0;
    this.destinations.add(s.patches[13].getRandomPoint());
    if (s.slot < 4)
      why = 100;
    else
      why = s.y;
    this.destinations.add(new PVector(random(s.x+50*this.preferences.get(0).scaleX, s.x+70*this.preferences.get(0).scaleX), why));
    //******************************************************************************************************************************
    //******************************************************************************************************************************
  
  
    
  } //End of determinePath

  
  
  //2 different drawMe methods
  
  void drawMeSmall() {
    fill(255,0,0);
    strokeWeight(1);
    circle(this.x,this.y,6);
  }
  
  void drawMeBig() {
    fill(255,0,0);
    strokeWeight(2.5);
    circle(zoomInX(this.x), zoomInY(this.y), 15);
  }
  
  
  
  
  void move() {
    
    if (this.destinations.size() > 0 && dist(this.x,this.y,this.destinations.get(0).x,this.destinations.get(0).y) < 1) {  //We've arrived at the destination at index 0
      
      if (this.destinations.get(0).z == 1)  // z-coordinate of 1 means we're leaving the mall
        allCustomers.remove(this);
        
      
      else {  //We are staying in the mall!
        
        if (this.destinations.get(0).z == 2)  //If the point we just arrived at is a non-checkpoint patch point, we stop for 2 seconds to check out the product on the shelf
          this.freeze = 120;
        
        this.destinations.remove(this.destinations.get(0)); //Remove the destination we just arrived at
        
        
        
        if (this.destinations.size() == 0) {  //Destinations is empty, so we have to set new destinations
        
          //We've just arrived at the mouth of a store
          if (this.preferences.size() > 1 && this.currentStore == null) {    
            this.currentStore = this.preferences.get(0);
            this.determinePath(this.preferences.get(0));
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
          
          
          //We've been to every store
          else if (this.preferences.size() == 1) {  
            if (this.x >= 250)
              this.destinations.add(new PVector(500,random(100,200),1));
            else
              this.destinations.add(new PVector(0,random(100,200),1));
          }
          
        } //End of setting new destinations
        
        
        //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
        /*
        else if (this.preferences.size() == 8) {  //We have arrived at the first store and we have no destinations lined up
          this.determinePath(this.preferences.get(0));
          this.currentStore = this.preferences.get(0);
          this.preferences.remove(this.preferences.get(0));
          
          this.vel = PVector.sub(this.destinations.get(0), new PVector(this.x,this.y));
          this.vel.setMag(this.speed);
        }
        
        
        else if (this.preferences.size() > 1) {  //We have reached the end of a store. Destinations is empty. It's time to set out towards the next one.
          
          this.preferences.remove(this.preferences.get(0));
          this.currentStore = null;
          
          this.destinations.add(new PVector(this.x, random(120,180)));  //Navigate to the middle of the mall so we don't stick to walls
          
          //Add destination to the mouth of the store
          float why = 0;
          if (this.preferences.get(0).slot < 4)
            why = this.preferences.get(0).y + 100;
          else
            why = this.preferences.get(0).y;
          this.destinations.add(new PVector(random(this.preferences.get(0).x+45, this.preferences.get(0).x+187.5-45), why));
          
          //Determine path through store
          this.determinePath(this.preferences.get(0));
          
          this.vel = PVector.sub(this.destinations.get(0), new PVector(this.x,this.y));
          this.vel.setMag(this.speed);
        }
        */
        //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
        
        
        
        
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
    
    
  } // End of move
  
  
  
  
  
  
  
  
} //End of customer class

/* =========================================================
 * ====                   WARNING                        ===
 * =========================================================
 * The code in this tab has been generated from the GUI form
 * designer and care should be taken when editing this file.
 * Only add/edit code inside the event handlers i.e. only
 * use lines between the matching comment tags. e.g.

 void myBtnEvents(GButton button) { //_CODE_:button1:12356:
     // It is safe to enter your event code here  
 } //_CODE_:button1:12356:
 
 * Do not rename this tab!
 * =========================================================
 */

public void nextField_change(GTextField source, GEvent event) { //_CODE_:nameField:556737:
  println("nameField - GTextField >> GEvent." + event + " @ " + millis());
} //_CODE_:nameField:556737:

public void stockField_change(GTextField source, GEvent event) { //_CODE_:stockField:507264:
  println("stockField - GTextField >> GEvent." + event + " @ " + millis());
} //_CODE_:stockField:507264:

public void priceField_change(GTextField source, GEvent event) { //_CODE_:priceField:812066:
  println("priceField - GTextField >> GEvent." + event + " @ " + millis());
} //_CODE_:priceField:812066:

public void costField_change(GTextField source, GEvent event) { //_CODE_:costField:386343:
  println("costField - GTextField >> GEvent." + event + " @ " + millis());
} //_CODE_:costField:386343:

public void techSlider_change(GCustomSlider source, GEvent event) { //_CODE_:techSlider:314750:
  println("techSlider - GCustomSlider >> GEvent." + event + " @ " + millis());
} //_CODE_:techSlider:314750:

public void entertainmentSlider_change(GCustomSlider source, GEvent event) { //_CODE_:entertainmentSlider:463087:
  println("entertainmentSlider - GCustomSlider >> GEvent." + event + " @ " + millis());
} //_CODE_:entertainmentSlider:463087:

public void sportsSlider_change(GCustomSlider source, GEvent event) { //_CODE_:sportsSlider:279920:
  println("sportsSlider - GCustomSlider >> GEvent." + event + " @ " + millis());
} //_CODE_:sportsSlider:279920:

public void fashionSlider_change(GCustomSlider source, GEvent event) { //_CODE_:fashionSlider:911812:
  println("fashionSlider - GCustomSlider >> GEvent." + event + " @ " + millis());
} //_CODE_:fashionSlider:911812:

public void homeSlider_change(GCustomSlider source, GEvent event) { //_CODE_:homeSlider:852975:
  println("homeSlider - GCustomSlider >> GEvent." + event + " @ " + millis());
} //_CODE_:homeSlider:852975:

public void artsSlider_change(GCustomSlider source, GEvent event) { //_CODE_:artsSlider:870433:
  println("artsSlider - GCustomSlider >> GEvent." + event + " @ " + millis());
} //_CODE_:artsSlider:870433:

public void healthSlider_change(GCustomSlider source, GEvent event) { //_CODE_:healthSlider:408715:
  println("healthSlider - GCustomSlider >> GEvent." + event + " @ " + millis());
} //_CODE_:healthSlider:408715:

public void complete_click(GButton source, GEvent event) { //_CODE_:complete:402119:
  String pName = nameField.getText().trim();
  String costText = costField.getText().trim();
  String priceText = priceField.getText().trim();
  String stockText = stockField.getText().trim();
  
  //Checks to see if any of the fields weren't filled
  if (pName.length() == 0 || costText.length() == 0 || priceText.length() == 0 || stockText.length() == 0) {  
    return;
  }
  
  //Gives the actual values to the text box values if check was passed
  float pCost = float(costText);
  float pPrice = float(priceText);
  int pStock = int(stockText);
  
  //Makes sure values are greater than 0, and are actually numbers
  if (pCost < 0 || pPrice < 0 || pStock < 0 || Float.isNaN(pCost) || Float.isNaN(pPrice)) {
    return;
  }
  

  //createProductOpen = false; 
  //hideProductMenu(); //Closes the window & GUI after creating a product
  int[] sliderValues = {
      techSlider.getValueI(),
      entertainmentSlider.getValueI(),
      sportsSlider.getValueI(),
      fashionSlider.getValueI(),
      homeSlider.getValueI(),
      artsSlider.getValueI(),
      healthSlider.getValueI()
    };
    
    int storeList = storeDropList.getSelectedIndex();
    if (storeList < 0 || storeList >= allStores.length) { //Defaults to our store if a prompt isnt selected
      storeList = 2;
    }
    
    allStores[storeList].addProduct(pName, pCost, pPrice, pStock, sliderValues);    
    //Resets the text boxes
    nameField.setText("");
    costField.setText("");
    priceField.setText("");
    stockField.setText("");
    
    //Resets the Niche Sliders
    techSlider.setValue(5);
    entertainmentSlider.setValue(5);
    sportsSlider.setValue(5);
    fashionSlider.setValue(5);
    homeSlider.setValue(5);
    artsSlider.setValue(5);
    healthSlider.setValue(5);
    
    //Resets to default window
    //hideProductMenu();
    //productButton.setText("Create a Product");
    //mainStoreOpen = false;
    //storeOpen = false;
    //openStore = null;
    //showGUIMenu1();
    //pageFlip.setVisible(true);
    //createProductOpen = false;
    
} //_CODE_:complete:402119:

public void popularitySlider_change(GCustomSlider source, GEvent event) { //_CODE_:popularitySlider:883378:
  
  println("custom_slider1 - GCustomSlider >> GEvent." + event + " @ " + millis());
} //_CODE_:popularitySlider:883378:

public void firstBias_click(GDropList source, GEvent event) { //_CODE_:firstBias:368013:
  println("firstBias - GDropList >> GEvent." + event + " @ " + millis());
} //_CODE_:firstBias:368013:

public void secondBias_click(GDropList source, GEvent event) { //_CODE_:secondBias:396043:
  println("secondBias - GDropList >> GEvent." + event + " @ " + millis());
} //_CODE_:secondBias:396043:

public void thirdBias_click(GDropList source, GEvent event) { //_CODE_:thirdBias:421750:
  println("thirdBias - GDropList >> GEvent." + event + " @ " + millis());
} //_CODE_:thirdBias:421750:

public void avgAgeSlider_change(GCustomSlider source, GEvent event) { //_CODE_:avgAgeSlider:774819:
  avgAge = avgAgeSlider.getValueF();
} //_CODE_:avgAgeSlider:774819:

public void sdSlider_change(GCustomSlider source, GEvent event) { //_CODE_:sdSlider:399712:
  sdAge = max(0.5, sdSlider.getValueF()); //Prevents agees from being negative
} //_CODE_:sdSlider:399712:

public void productButton_clicked(GButton source, GEvent event) { //_CODE_:productButton:618055:
  if (!createProductOpen) {
    productButton.setText("Back");
    createProductOpen = true;
    mainStoreOpen = false;
    storeOpen = true;
    openStore = allStores[storeDropList.getSelectedIndex()];
    if (storeDropList.getSelectedIndex() == 2)
      mainStoreOpen = true;
    showProductMenu();
    hideGUIMenu1();
    pageFlip.setVisible(false);
    hideGUIMenu2();
    guiPage2 = false;
    pageFlip.setText("Page 1 of 2");
  }
  
  else {
    productButton.setText("Create a Product");
    guiPage2 = false;
    createProductOpen = false;
    mainStoreOpen = false;
    storeOpen = false;
    openStore = null;
    hideProductMenu();
    showGUIMenu1();
    pageFlip.setVisible(true);
    hideGUIMenu2();
    pageFlip.setText("Page 1 of 2");
  }
    
} //_CODE_:productButton:618055:

public void storeDropList_clicked(GDropList source, GEvent event) { //_CODE_:storeDropList:486237:
  mainStoreOpen = false;
  storeOpen = true;
  openStore = allStores[storeDropList.getSelectedIndex()];
  if (storeDropList.getSelectedIndex() == 2)
    mainStoreOpen = true;
} //_CODE_:storeDropList:486237:

public void incomeField_change(GTextField source, GEvent event) { //_CODE_:incomeField:848332:
  avgInc = incomeField.getValueF();
} //_CODE_:incomeField:848332:

public void responsibilitySlider_change(GCustomSlider source, GEvent event) { //_CODE_:responsibilitySlider:871218:
  avgRes = responsibilitySlider.getValueI();
} //_CODE_:responsibilitySlider:871218:

public void pageFlip_clicked(GButton source, GEvent event) { //_CODE_:pageFlip:669288:
  if (!guiPage2) {
    guiPage2 = true;
    hideGUIMenu1();
    showGUIMenu2();
    pageFlip.setText("Page 2 of 2");
  }
  
  else {
    guiPage2 = false;
    showGUIMenu1();
    hideGUIMenu2();
    pageFlip.setText("Page 1 of 2");
  }
} //_CODE_:pageFlip:669288:

public void techDemo_click(GButton source, GEvent event) { //_CODE_:techDemo:373225:
  popularitySlider.setValue(4);
  firstBias.setSelected(0);
  secondBias.setSelected(0);
  thirdBias.setSelected(0);
  avgAgeSlider.setValue(30);
  sdSlider.setValue(25);
  incomeField.setText("90000");
  responsibilitySlider.setValue(80);
} //_CODE_:techDemo:373225:

public void entertainmentDemo_click(GButton source, GEvent event) { //_CODE_:entertainmentDemo:570095:
  popularitySlider.setValue(5);
  firstBias.setSelected(1);
  secondBias.setSelected(1);
  thirdBias.setSelected(1);
  avgAgeSlider.setValue(45);
  sdSlider.setValue(20);
  incomeField.setText("110000");
  responsibilitySlider.setValue(60);} //_CODE_:entertainmentDemo:570095:

public void sportsDemo_click(GButton source, GEvent event) { //_CODE_:sportsDemo:701026:
  popularitySlider.setValue(4);
  firstBias.setSelected(2);
  secondBias.setSelected(2);
  thirdBias.setSelected(2);
  avgAgeSlider.setValue(25);
  sdSlider.setValue(15);
  incomeField.setText("80000");
  responsibilitySlider.setValue(50);
} //_CODE_:sportsDemo:701026:

public void fashionDemo_click(GButton source, GEvent event) { //_CODE_:fashionDemo:893916:
  popularitySlider.setValue(4);
  firstBias.setSelected(3);
  secondBias.setSelected(3);
  thirdBias.setSelected(3);
  avgAgeSlider.setValue(25);
  sdSlider.setValue(13);
  incomeField.setText("70000");
  responsibilitySlider.setValue(40);
} //_CODE_:fashionDemo:893916:

public void homeDemo_click(GButton source, GEvent event) { //_CODE_:homeDemo:416130:
  popularitySlider.setValue(1);
  firstBias.setSelected(4);
  secondBias.setSelected(4);
  thirdBias.setSelected(4);
  avgAgeSlider.setValue(50);
  sdSlider.setValue(10);
  incomeField.setText("120000");
  responsibilitySlider.setValue(75);
} //_CODE_:homeDemo:416130:

public void artsDemo_click(GButton source, GEvent event) { //_CODE_:artsDemo:625787:
  popularitySlider.setValue(2);
  firstBias.setSelected(5);
  secondBias.setSelected(5);
  thirdBias.setSelected(5);
  avgAgeSlider.setValue(40);
  sdSlider.setValue(25);
  incomeField.setText("60000");
  responsibilitySlider.setValue(90);
} //_CODE_:artsDemo:625787:

public void healthDemo_click(GButton source, GEvent event) { //_CODE_:healthDemo:943425:
  popularitySlider.setValue(0.5);
  firstBias.setSelected(6);
  secondBias.setSelected(6);
  thirdBias.setSelected(6);
  avgAgeSlider.setValue(60);
  sdSlider.setValue(25);
  incomeField.setText("100000");
  responsibilitySlider.setValue(100);
} //_CODE_:healthDemo:943425:

public void resetButton_click(GButton source, GEvent event) { //_CODE_:resetButton:962535:
  allCustomers.clear(); //Just removes all the customers
} //_CODE_:resetButton:962535:

public void removeButton_click(GButton source, GEvent event) { //_CODE_:removeButton:692019:
    int storeNum = storeDropList.getSelectedIndex();
    if (storeNum >= 0 && storeNum < allStores.length) {
      clearStore(allStores[storeNum]);
    }
} //_CODE_:removeButton:692019:



// Create all the GUI controls. 
// autogenerated do not edit
public void createGUI(){
  G4P.messagesEnabled(false);
  G4P.setGlobalColorScheme(GCScheme.BLUE_SCHEME);
  G4P.setMouseOverEnabled(false);
  surface.setTitle("Sketch Window");
  nameField = new GTextField(this, 50, 30, 200, 30, G4P.SCROLLBARS_NONE);
  nameField.setPromptText("Change Product Name Here...");
  nameField.setOpaque(true);
  nameField.addEventHandler(this, "nextField_change");
  stockField = new GTextField(this, 300, 30, 200, 30, G4P.SCROLLBARS_NONE);
  stockField.setPromptText("Change Stock # Here... (i.e. 50)");
  stockField.setOpaque(true);
  stockField.addEventHandler(this, "stockField_change");
  priceField = new GTextField(this, 50, 70, 200, 30, G4P.SCROLLBARS_NONE);
  priceField.setPromptText("Change Sell Cost Here... (i.e. 29.99)");
  priceField.setOpaque(true);
  priceField.addEventHandler(this, "priceField_change");
  costField = new GTextField(this, 300, 70, 200, 30, G4P.SCROLLBARS_NONE);
  costField.setPromptText("Change Purchase Cost Here...");
  costField.setOpaque(true);
  costField.addEventHandler(this, "costField_change");
  nicheLabel = new GLabel(this, 175, 110, 200, 20);
  nicheLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  nicheLabel.setText("Change Category Appeals Here...");
  nicheLabel.setOpaque(false);
  techSlider = new GCustomSlider(this, 50, 160, 200, 50, "grey_blue");
  techSlider.setShowValue(true);
  techSlider.setShowLimits(true);
  techSlider.setLimits(5, 0, 10);
  techSlider.setNbrTicks(11);
  techSlider.setStickToTicks(true);
  techSlider.setShowTicks(true);
  techSlider.setNumberFormat(G4P.INTEGER, 0);
  techSlider.setOpaque(false);
  techSlider.addEventHandler(this, "techSlider_change");
  entertainmentSlider = new GCustomSlider(this, 300, 160, 200, 50, "grey_blue");
  entertainmentSlider.setShowValue(true);
  entertainmentSlider.setShowLimits(true);
  entertainmentSlider.setLimits(5, 0, 10);
  entertainmentSlider.setNbrTicks(11);
  entertainmentSlider.setStickToTicks(true);
  entertainmentSlider.setShowTicks(true);
  entertainmentSlider.setNumberFormat(G4P.INTEGER, 0);
  entertainmentSlider.setOpaque(false);
  entertainmentSlider.addEventHandler(this, "entertainmentSlider_change");
  sportsSlider = new GCustomSlider(this, 50, 235, 200, 50, "grey_blue");
  sportsSlider.setShowValue(true);
  sportsSlider.setShowLimits(true);
  sportsSlider.setLimits(5, 0, 10);
  sportsSlider.setNbrTicks(11);
  sportsSlider.setStickToTicks(true);
  sportsSlider.setShowTicks(true);
  sportsSlider.setNumberFormat(G4P.INTEGER, 0);
  sportsSlider.setOpaque(false);
  sportsSlider.addEventHandler(this, "sportsSlider_change");
  fashionSlider = new GCustomSlider(this, 300, 235, 200, 50, "grey_blue");
  fashionSlider.setShowValue(true);
  fashionSlider.setShowLimits(true);
  fashionSlider.setLimits(5, 0, 10);
  fashionSlider.setNbrTicks(11);
  fashionSlider.setStickToTicks(true);
  fashionSlider.setShowTicks(true);
  fashionSlider.setNumberFormat(G4P.INTEGER, 0);
  fashionSlider.setOpaque(false);
  fashionSlider.addEventHandler(this, "fashionSlider_change");
  homeSlider = new GCustomSlider(this, 50, 310, 200, 50, "grey_blue");
  homeSlider.setShowValue(true);
  homeSlider.setShowLimits(true);
  homeSlider.setLimits(5, 0, 10);
  homeSlider.setNbrTicks(11);
  homeSlider.setStickToTicks(true);
  homeSlider.setShowTicks(true);
  homeSlider.setNumberFormat(G4P.INTEGER, 0);
  homeSlider.setOpaque(false);
  homeSlider.addEventHandler(this, "homeSlider_change");
  artsSlider = new GCustomSlider(this, 300, 310, 200, 50, "grey_blue");
  artsSlider.setShowValue(true);
  artsSlider.setShowLimits(true);
  artsSlider.setLimits(5, 0, 10);
  artsSlider.setNbrTicks(11);
  artsSlider.setStickToTicks(true);
  artsSlider.setShowTicks(true);
  artsSlider.setNumberFormat(G4P.INTEGER, 0);
  artsSlider.setOpaque(false);
  artsSlider.addEventHandler(this, "artsSlider_change");
  healthSlider = new GCustomSlider(this, 50, 385, 200, 50, "grey_blue");
  healthSlider.setShowValue(true);
  healthSlider.setShowLimits(true);
  healthSlider.setLimits(5, 0, 10);
  healthSlider.setNbrTicks(11);
  healthSlider.setStickToTicks(true);
  healthSlider.setShowTicks(true);
  healthSlider.setNumberFormat(G4P.INTEGER, 0);
  healthSlider.setOpaque(false);
  healthSlider.addEventHandler(this, "healthSlider_change");
  complete = new GButton(this, 300, 385, 200, 50);
  complete.setText("CREATE PRODUCT");
  complete.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  complete.addEventHandler(this, "complete_click");
  techLabel = new GLabel(this, 50, 140, 200, 20);
  techLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  techLabel.setText("Technology");
  techLabel.setOpaque(false);
  entertainmentLabel = new GLabel(this, 300, 140, 200, 20);
  entertainmentLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  entertainmentLabel.setText("Entertainment");
  entertainmentLabel.setOpaque(false);
  sportsLabel = new GLabel(this, 50, 215, 200, 20);
  sportsLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  sportsLabel.setText("Sports");
  sportsLabel.setOpaque(false);
  fashionLabel = new GLabel(this, 300, 215, 200, 20);
  fashionLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  fashionLabel.setText("Fashion");
  fashionLabel.setOpaque(false);
  homeLabel = new GLabel(this, 50, 290, 200, 20);
  homeLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  homeLabel.setText("Home");
  homeLabel.setOpaque(false);
  artsLabel = new GLabel(this, 300, 290, 200, 20);
  artsLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  artsLabel.setText("Arts");
  artsLabel.setOpaque(false);
  healthLabel = new GLabel(this, 50, 365, 200, 20);
  healthLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  healthLabel.setText("Health");
  healthLabel.setOpaque(false);
  popularitySlider = new GCustomSlider(this, 775, 25, 250, 50, "grey_blue");
  popularitySlider.setShowLimits(true);
  popularitySlider.setLimits(1.0, 0.0, 5.0);
  popularitySlider.setNbrTicks(52);
  popularitySlider.setNumberFormat(G4P.DECIMAL, 0);
  popularitySlider.setOpaque(false);
  popularitySlider.addEventHandler(this, "popularitySlider_change");
  popularityLabel = new GLabel(this, 775, 10, 250, 20);
  popularityLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  popularityLabel.setText("Mall Popularity");
  popularityLabel.setOpaque(false);
  biasLabel = new GLabel(this, 775, 75, 250, 20);
  biasLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  biasLabel.setText("Mall Bias");
  biasLabel.setOpaque(false);
  firstBias = new GDropList(this, 775, 95, 80, 160, 7, 10);
  firstBias.setItems(loadStrings("list_368013"), 0);
  firstBias.addEventHandler(this, "firstBias_click");
  secondBias = new GDropList(this, 860, 95, 80, 160, 7, 10);
  secondBias.setItems(loadStrings("list_396043"), 0);
  secondBias.addEventHandler(this, "secondBias_click");
  thirdBias = new GDropList(this, 945, 95, 80, 160, 7, 10);
  thirdBias.setItems(loadStrings("list_421750"), 0);
  thirdBias.addEventHandler(this, "thirdBias_click");
  ageLabel = new GLabel(this, 775, 130, 250, 20);
  ageLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  ageLabel.setText("Age Adjustments");
  ageLabel.setOpaque(false);
  avgAgeSlider = new GCustomSlider(this, 775, 160, 250, 50, "grey_blue");
  avgAgeSlider.setShowValue(true);
  avgAgeSlider.setShowLimits(true);
  avgAgeSlider.setLimits(22, 10, 100);
  avgAgeSlider.setNbrTicks(92);
  avgAgeSlider.setNumberFormat(G4P.INTEGER, 0);
  avgAgeSlider.setOpaque(false);
  avgAgeSlider.addEventHandler(this, "avgAgeSlider_change");
  avgAgeLabel = new GLabel(this, 775, 150, 250, 20);
  avgAgeLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  avgAgeLabel.setText("Average Age");
  avgAgeLabel.setOpaque(false);
  sdLabel = new GLabel(this, 775, 200, 250, 20);
  sdLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  sdLabel.setText("Age Deviation");
  sdLabel.setOpaque(false);
  sdSlider = new GCustomSlider(this, 775, 215, 250, 50, "grey_blue");
  sdSlider.setShowValue(true);
  sdSlider.setShowLimits(true);
  sdSlider.setLimits(12, 1, 25);
  sdSlider.setNbrTicks(14);
  sdSlider.setStickToTicks(true);
  sdSlider.setShowTicks(true);
  sdSlider.setNumberFormat(G4P.INTEGER, 0);
  sdSlider.setOpaque(false);
  sdSlider.addEventHandler(this, "sdSlider_change");
  productButton = new GButton(this, 885, 415, 150, 30);
  productButton.setText("Create a Product");
  productButton.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  productButton.addEventHandler(this, "productButton_clicked");
  storePickLabel = new GLabel(this, 525, 30, 200, 20);
  storePickLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  storePickLabel.setText("Pick a Store...");
  storePickLabel.setOpaque(false);
  storeDropList = new GDropList(this, 525, 55, 200, 180, 8, 10);
  storeDropList.setItems(loadStrings("list_486237"), 2);
  storeDropList.addEventHandler(this, "storeDropList_clicked");
  incomeLabel = new GLabel(this, 775, 10, 250, 20);
  incomeLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  incomeLabel.setText("Income Range");
  incomeLabel.setOpaque(false);
  incomeField = new GTextField(this, 775, 25, 250, 30, G4P.SCROLLBARS_NONE);
  incomeField.setPromptText("Type Income Range Here... (i.e. 52000)");
  incomeField.setOpaque(true);
  incomeField.addEventHandler(this, "incomeField_change");
  responsibilityLabel = new GLabel(this, 775, 75, 250, 20);
  responsibilityLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  responsibilityLabel.setText("Customer Responsibility");
  responsibilityLabel.setOpaque(false);
  responsibilitySlider = new GCustomSlider(this, 775, 85, 250, 50, "grey_blue");
  responsibilitySlider.setShowLimits(true);
  responsibilitySlider.setLimits(50, 0, 100);
  responsibilitySlider.setNbrTicks(101);
  responsibilitySlider.setNumberFormat(G4P.INTEGER, 0);
  responsibilitySlider.setOpaque(false);
  responsibilitySlider.addEventHandler(this, "responsibilitySlider_change");
  pageFlip = new GButton(this, 765, 415, 110, 30);
  pageFlip.setText("Page 1 of 2");
  pageFlip.setLocalColorScheme(GCScheme.GOLD_SCHEME);
  pageFlip.addEventHandler(this, "pageFlip_clicked");
  techDemo = new GButton(this, 775, 160, 120, 30);
  techDemo.setText("Tech");
  techDemo.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  techDemo.addEventHandler(this, "techDemo_click");
  entertainmentDemo = new GButton(this, 905, 160, 120, 30);
  entertainmentDemo.setText("Entertainment");
  entertainmentDemo.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  entertainmentDemo.addEventHandler(this, "entertainmentDemo_click");
  sportsDemo = new GButton(this, 775, 200, 120, 30);
  sportsDemo.setText("Sports");
  sportsDemo.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  sportsDemo.addEventHandler(this, "sportsDemo_click");
  fashionDemo = new GButton(this, 905, 200, 120, 30);
  fashionDemo.setText("Fashion");
  fashionDemo.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  fashionDemo.addEventHandler(this, "fashionDemo_click");
  homeDemo = new GButton(this, 775, 240, 120, 30);
  homeDemo.setText("Home");
  homeDemo.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  homeDemo.addEventHandler(this, "homeDemo_click");
  artsDemo = new GButton(this, 905, 240, 120, 30);
  artsDemo.setText("Arts");
  artsDemo.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  artsDemo.addEventHandler(this, "artsDemo_click");
  healthDemo = new GButton(this, 775, 280, 120, 30);
  healthDemo.setText("Health");
  healthDemo.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  healthDemo.addEventHandler(this, "healthDemo_click");
  demoLabel = new GLabel(this, 775, 140, 250, 20);
  demoLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  demoLabel.setText("Demos");
  demoLabel.setOpaque(false);
  resetButton = new GButton(this, 775, 350, 250, 30);
  resetButton.setText("Remove Customers");
  resetButton.setLocalColorScheme(GCScheme.RED_SCHEME);
  resetButton.addEventHandler(this, "resetButton_click");
  removeButton = new GButton(this, 750, 45, 200, 30);
  removeButton.setText("Remove Products from Store");
  removeButton.setLocalColorScheme(GCScheme.RED_SCHEME);
  removeButton.addEventHandler(this, "removeButton_click");
}

// Variable declarations 
// autogenerated do not edit
GTextField nameField; 
GTextField stockField; 
GTextField priceField; 
GTextField costField; 
GLabel nicheLabel; 
GCustomSlider techSlider; 
GCustomSlider entertainmentSlider; 
GCustomSlider sportsSlider; 
GCustomSlider fashionSlider; 
GCustomSlider homeSlider; 
GCustomSlider artsSlider; 
GCustomSlider healthSlider; 
GButton complete; 
GLabel techLabel; 
GLabel entertainmentLabel; 
GLabel sportsLabel; 
GLabel fashionLabel; 
GLabel homeLabel; 
GLabel artsLabel; 
GLabel healthLabel; 
GCustomSlider popularitySlider; 
GLabel popularityLabel; 
GLabel biasLabel; 
GDropList firstBias; 
GDropList secondBias; 
GDropList thirdBias; 
GLabel ageLabel; 
GCustomSlider avgAgeSlider; 
GLabel avgAgeLabel; 
GLabel sdLabel; 
GCustomSlider sdSlider; 
GButton productButton; 
GLabel storePickLabel; 
GDropList storeDropList; 
GLabel incomeLabel; 
GTextField incomeField; 
GLabel responsibilityLabel; 
GCustomSlider responsibilitySlider; 
GButton pageFlip; 
GButton techDemo; 
GButton entertainmentDemo; 
GButton sportsDemo; 
GButton fashionDemo; 
GButton homeDemo; 
GButton artsDemo; 
GButton healthDemo; 
GLabel demoLabel; 
GButton resetButton; 
GButton removeButton; 

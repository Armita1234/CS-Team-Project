float zoomInX(float input) { //Converts x-values from zoomed out to zoomed in views
  
  return 2.5*(input-375) + 15.625;
  
}


float zoomInY(float input) { //Same thing for y-values
  
  return 2.5*(input) + 50;
  
}



//GUI Commands
void showProductMenu() {
  nameField.setVisible(true);
  costField.setVisible(true);
  priceField.setVisible(true);
  stockField.setVisible(true);
  complete.setVisible(true);
  
  techSlider.setVisible(true);
  entertainmentSlider.setVisible(true);
  sportsSlider.setVisible(true);
  fashionSlider.setVisible(true);
  homeSlider.setVisible(true);
  artsSlider.setVisible(true);
  healthSlider.setVisible(true);
  
  techLabel.setVisible(true);
  entertainmentLabel.setVisible(true);
  sportsLabel.setVisible(true);
  fashionLabel.setVisible(true);
  homeLabel.setVisible(true);
  artsLabel.setVisible(true);
  healthLabel.setVisible(true);
  nicheLabel.setVisible(false);
  
}

void hideProductMenu() {
  nameField.setVisible(false);
  costField.setVisible(false);
  priceField.setVisible(false);
  stockField.setVisible(false);
  complete.setVisible(false);
  
  techSlider.setVisible(false);
  entertainmentSlider.setVisible(false);
  sportsSlider.setVisible(false);
  fashionSlider.setVisible(false);
  homeSlider.setVisible(false);
  artsSlider.setVisible(false);
  healthSlider.setVisible(false);
  
  techLabel.setVisible(false);
  entertainmentLabel.setVisible(false);
  sportsLabel.setVisible(false);
  fashionLabel.setVisible(false);
  homeLabel.setVisible(false);
  artsLabel.setVisible(false);
  healthLabel.setVisible(false);
  nicheLabel.setVisible(false);
  
}

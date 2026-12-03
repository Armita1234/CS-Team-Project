float zoomInX(float input) { //Converts x-values from zoomed out to zoomed in views
  
  return 2.5*(input-375) + 15.625;
  
}


float zoomInY(float input) { //Same thing for y-values
  
  return 2.5*(input) + 50;
  
}

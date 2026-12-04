class Bullet extends Floater{
  public Bullet(Spaceship theShip){
       corners = 4;
       xCorners = new int[]{2, -2, -2, 2};
       yCorners = new int[]{-3, -3, 3, 3};
       myColor = color(255, 255, 255);
       myPointDirection = 0;
       myCenterX = theShip.getCenterX();
       myCenterY = theShip.getCenterY();
       myPointDirection = theShip.getPointDirection();
  }
  public void move(){    
    super.move();   
  }
  public double getCenterX(){return myCenterX;}
  public double getCenterY(){return myCenterY;}
  //public void show(){
  
  //}
}

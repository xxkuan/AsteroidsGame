class Spaceship extends Floater{   
  private int myHealth;  
  public Spaceship(int aX, int aY){
        corners = 3;
        xCorners = new int[]{-8, 16, -8};
        yCorners = new int[]{-8, 0, 8};
        myColor = color(255, 255, 255);
        myPointDirection = Math.random()*360;
        myCenterX = aX;
        myCenterY = aY;
    
        myHealth = 100;
    }
    public void setXspeed(double xxSpeed){myXspeed = xxSpeed;}
    public void setYspeed(double yySpeed){myYspeed = yySpeed;}
    public double getXspeed(){return myXspeed;}
    public double getYspeed(){return myYspeed;}
    public void setCenterX(double xxx){myCenterX = xxx;}
    public void setCenterY(double yyy){myCenterY = yyy;}
    public void setDirection(double dir){myPointDirection = dir;}
    public double getCenterX(){return myCenterX;}
    public double getCenterY(){return myCenterY;}
    public double getPointDirection(){return myPointDirection;}
    
    public int getHP(){return myHealth;}
    public void setHP(int pp){myHealth = pp;}
}

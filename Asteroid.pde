class Asteroid extends Floater{
    private double rotation;
    public Asteroid(int aX, int aY, double dir){
        rotation = 10;
      
        corners = 5;
        xCorners = new int[]{6, 12, 0, -12, -6};
        yCorners = new int[]{-12, 0, 12, 0, -12};
        myColor = color(74, 65, 42);
        myPointDirection = dir;
        myCenterX = aX;
        myCenterY = aY;
    }
    public void move(){
      turn(rotation);
      super.move();
    }
    
    public void setXspeed(double xxSpeed){myXspeed = xxSpeed;}
    public void setYspeed(double yySpeed){myYspeed = yySpeed;}
    public double getXspeed(){return myXspeed;}
    public double getYspeed(){return myYspeed;}
    public double getCenterX(){return myCenterX;}
    public double getCenterY(){return myCenterY;}
}

class Fasteroid extends Asteroid {

    public Fasteroid(int x, int y, double dir) {
        super(x, y, dir);

        //extra speed
        accelerate(0.5);
    }
}

//to do
//hyperspace limit bar
//do not hyperspace on top of asteroids
//make fast asteroids (via child class)

Spaceship aShip = new Spaceship(300, 300);
//Bullet aBullet = new Bullet(aShip);
Star[] backStars = new Star[100];
//Asteroid bob = new Asteroid(200, 200);
ArrayList <Asteroid> asteroids = new ArrayList <Asteroid>();
ArrayList <Bullet> bullets = new ArrayList <Bullet>();
boolean pressedH = false;
boolean pressedW = false;
boolean pressedS = false;
boolean pressedA = false;
boolean pressedD = false;

public void setup() {
  background(0);
  size(600, 600);
  //bob.setXspeed(2); bob.setYspeed(2);
    aShip.setXspeed(0);
    aShip.setYspeed(0);
    for(int i = 0; i < backStars.length; i++){
      backStars[i] = new Star((Math.random()*600), (Math.random()*600));
      backStars[i].show();
    }
}

public void draw() {
  background(0);
  aShip.move();
  aShip.show();
  //aBullet.show();
  //bob.accelerate(0.1);
  //bob.move(); bob.show();
  if((int)(Math.random()*100) > 98){
    asteroids.add(new Asteroid((int)(Math.random()*600), (int)(Math.random()*10)));
  }

  for(int i = asteroids.size() - 1; i > 0; i--){
    asteroids.get(i).show();
    asteroids.get(i).move();
    asteroids.get(i).accelerate(0.1);
    if(dist((float)aShip.getCenterX(), (float)aShip.getCenterY(), (float)asteroids.get(i).getCenterX(), (float)asteroids.get(i).getCenterY()) <= 20){
      asteroids.remove(i);
    }
  }
  
  //first loop to clean up before another loop
  for(int i = bullets.size() - 1; i >= 0; i--){
    bullets.get(i).show();
    
    //clean bullets hitting edges
    if (bullets.get(i).getCenterX() == width || bullets.get(i).getCenterX() == 0){
    bullets.remove(i);
    }
    else if (bullets.get(i).getCenterY() == height || bullets.get(i).getCenterY() == 0){
    bullets.remove(i);  
    }
  }
    
  for(int i = bullets.size() - 1; i >= 0; i--){
    for(int k = asteroids.size() - 1; k > 0; k--){
      if(dist((float)bullets.get(i).getCenterX(), (float)bullets.get(i).getCenterY(), (float)asteroids.get(i).getCenterX(), (float)asteroids.get(i).getCenterY()) <= 40){
        asteroids.remove(k);
        bullets.remove(i);
      }  
    }
  }
  
  for(int i = bullets.size() - 1; i >= 0; i--){
    bullets.get(i).move();
    bullets.get(i).accelerate(6);  
  }
  
  for(int i = 0; i < backStars.length; i++){   
      backStars[i].show();
  }
  
  if(pressedH){}
  if(pressedW){aShip.accelerate(0.12);}
  if(pressedS){aShip.accelerate(-0.05);}
  if(pressedA){aShip.turn(-10);}
  if(pressedD){aShip.turn(10);}
  
  if(aShip.getXspeed() > 0 && aShip.getYspeed() > 0){aShip.accelerate(-0.1);}
}

public void keyPressed(){
  if(key == 'h'){
    pressedH = true;
    aShip.setXspeed(0); aShip.setYspeed(0);
    aShip.setCenterX(Math.random()*600); aShip.setCenterY(Math.random()*600); aShip.setDirection(Math.random()*360);
  }
  if(key == 'a'){
    pressedA = true;
  }
  if(key == 'd'){
    pressedD = true;
  }
  if(key == 'w'){
    pressedW = true;
  }
  if(key == 's'){
    pressedS = true;
  }
  if(key == ' '){
    bullets.add(new Bullet(aShip));
  }
}

public void keyReleased(){
  if(key == 'h'){
    pressedH = false;
  }
  if(key == 'a'){
    pressedA = false;
  }
  if(key == 'd'){
    pressedD = false;
  }
  if(key == 'w'){
    pressedW = false;
  }
  if(key == 's'){
    pressedS = false;
  } 
}

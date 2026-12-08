//to do
//hyperspace limit bar
//health and point sys
//waves?
//speedier bois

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
  
  //check if ded
  if(aShip.getHP() <= 0){}

  //speed caps
  float speed = (float)Math.sqrt(
    Math.pow(aShip.getXspeed(), 2) +
    Math.pow(aShip.getYspeed(), 2) //square then sqrt so non-neg nums
  );
  if(speed > 5){
    aShip.setXspeed(aShip.getXspeed() * 5 / speed); //slowly divide it out
    aShip.setYspeed(aShip.getYspeed() * 5 / speed);
  }

  //Make new asteroids
  if((int)(Math.random()*100) > 98){

    int x; int y;
    
    //make options for left or right sides
    if (Math.random() < 0.5) {
        x = (int)(Math.random()*600);
        y = (int)(Math.random()*10);
        if(Math.random() < 0.25){
        asteroids.add(new Fasteroid(x, y, 0));
        }
        else{
        asteroids.add(new Asteroid(x, y, 0));
        }
    } else {
        x = (int)(Math.random()*600);
        y = 600 - (int)(Math.random()*10);
        if(Math.random() < 0.25){
        asteroids.add(new Fasteroid(x, y, 180));
        }
        else{
        asteroids.add(new Asteroid(x, y, 180));
    } 
  
   }
    
  }
  
  //asteroid movement and ship collision
  for(int i = asteroids.size() - 1; i >= 0; i--){
    asteroids.get(i).show();
    asteroids.get(i).move();
    asteroids.get(i).accelerate(0.1);
    
   if(dist(
    (float)aShip.getCenterX(), 
    (float)aShip.getCenterY(), 
    (float)asteroids.get(i).getCenterX(), 
    (float)asteroids.get(i).getCenterY()
    ) <= 20){
      asteroids.remove(i);
      aShip.setHP(aShip.getHP() - 10);
    }
  }
  
  //clean bullets going offscreen
  for(int i = bullets.size() - 1; i >= 0; i--){
    bullets.get(i).show();
    
    //clean bullets hitting edges
    if (bullets.get(i).getCenterX() >= width || bullets.get(i).getCenterX() <= 0){
    bullets.remove(i);
    }
    else if (bullets.get(i).getCenterY() >= height || bullets.get(i).getCenterY() <= 0){
    bullets.remove(i);  
    }
  }
  
  //move bullets
  for(int i = bullets.size() - 1; i >= 0; i--){
    bullets.get(i).move();
    bullets.get(i).accelerate(6);  
  }
  
  //asteroid-bullet collision
  for(int i = bullets.size() - 1; i >= 0; i--){
    for(int k = asteroids.size() - 1; k >= 0; k--){
      if(dist(
      (float)bullets.get(i).getCenterX(), 
      (float)bullets.get(i).getCenterY(), 
      (float)asteroids.get(k).getCenterX(), 
      (float)asteroids.get(k).getCenterY()
      ) <= 40){
        asteroids.remove(k);
        bullets.remove(i);
        break;
      }  
    }
  }
  
  //show stars
  for(int i = 0; i < backStars.length; i++){   
      backStars[i].show();
  }
  
  if(pressedH){}
  if(pressedW){aShip.accelerate(0.12);}
  if(pressedS){aShip.accelerate(-0.05);}
  if(pressedA){aShip.turn(-10);}
  if(pressedD){aShip.turn(10);}
  
  //friction
  aShip.setXspeed(aShip.getXspeed() * 0.99);
  aShip.setYspeed(aShip.getYspeed() * 0.99);
}

public void keyPressed(){
  //hyperspace - spawn in 'safe' place
  if(key == 'h'){
    boolean safe = false;
    while(safe == false){
        safe = true;
        aShip.setCenterX(Math.random()*600);
        aShip.setCenterY(Math.random()*600);
        for(int i = asteroids.size() - 1; i >= 0; i--){
            if(dist(
                (float)aShip.getCenterX(),
                (float)aShip.getCenterY(),
                (float)asteroids.get(i).getCenterX(),
                (float)asteroids.get(i).getCenterY()
            ) <= 50){
                safe = false;
                break; //if it lands somewhere away from asteroid, we done
            }
        }
    }

    aShip.setXspeed(0);
    aShip.setYspeed(0);
    aShip.setDirection(Math.random()*360);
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

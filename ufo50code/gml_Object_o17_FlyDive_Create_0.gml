event_inherited();
depth = 50;
hp = 100;
state = 2;
blinkSprite = s17_FlyDamage;

if (x > 108)
    xVel = 0.01;

if (x < 108)
    xVel = -0.01;

stopY = 32;
image_index = scrIRandomRange(0, 3);
image_speed = 0.25;

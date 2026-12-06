event_inherited();
depth = 50;
hp = 1000;
scoreVal = 100;
blinkSprite = s17_FlyDamage;

if (x > 192)
    xVel = 0.01;

if (x < 192)
    xVel = -0.01;

stopY = 32;
angle = 0;
dist = 0;
extend = true;
image_index = scrIRandomRange(0, 3);
image_speed = 0.25;

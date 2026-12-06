event_inherited();
depth = 50;
hp = 100;
scoreVal = 10;
blinkSprite = s17_FlyDamage;

if (x > 192)
    xVel = 0.01;

if (x < 192)
    xVel = -0.01;

stopY = 32;
tSpawn = 0;
image_index = scrIRandomRange(0, 3);
image_speed = 0.25;

event_inherited();
depth = 50;
hp = 3000;
big = true;
scoreVal = 400;
blinkSprite = s17_FlyBigDamage;
currSpeed = 2;
direction = 270;
speed = currSpeed;
stopY = 96;

for (var i = 0; i < 8; i++)
{
    var obj = instance_create(x, y, o17_FlySurround);
    obj.angle = degtorad(45 * i);
}

image_speed = 0.25;

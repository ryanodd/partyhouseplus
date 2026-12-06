depth = 99999;
state = 0;
type = 0;
subtype = 0;
hp = 1;
damage = 25;
destroyOnHit = false;
smallShadow = false;
collect = false;
contains = -1;

if (x == 2944)
    contains = 0;
else if (x == 3200)
    contains = 1;

hittable = false;
value = 0;
deathDrop = false;
blinkTime = 10;
blinkToggle = false;
floorCountDead = 200;
floorCount = 0;
faceLeft = false;
explode = 0;
thrower = -1;
throwerCount = 0;
z = 256;
zVel = 0;
grav = 0.25;
ignoreCollisionsUntilLanded = true;

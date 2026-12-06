scrInputClear();
state = 0;
godmode = false;
tiltX = 0;
tiltY = 0;
tThrust = 0;
spriteFree = true;
z = 0;
life = 3;
tDeath = 0;
invincible = 0;
roomX = 192;
roomY = 128;
xx = x;
yy = y;
xSpeed = 0;
ySpeed = 0;
acc = 0.2;
speedMax = 2.4;
ySpawn = 0;
tFire = 0;
fireRate = 7;
burstCount = 0;
tFireB = 0;
fireRateB = 12;
face = 1;
dirAim = 0;
xDly = -1;
xBeam = 18;
yBeam = 0;
xRel = 192;
yRel = 160;
xOff = x - xRel;
yOff = y - yRel;
tTrail = 0;

for (var i = 60; i >= 0; i--)
{
    xTrail[i] = x;
    yTrail[i] = y;
    imgTrail[i] = image_index;
}

image_speed = 0;

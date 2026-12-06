invincible = 0;
invincibleflash = -1;
hp = 1;
pRelease = 0;
drift = 0;
drifthold = 0;
driftgauge = 1;
pdriftgauge = driftgauge;
driftincrement = 0;
driftfxframe = 0;
driftframe = 2;
driftflash = 1;
xsp = 0;
ysp = 0;
aim = 0;
aimGoal = 0;
muzzleSide = 1;
shoot = 0;
pshoot = 0;
burst = 0;
shootInterval = 0;

for (var i = 2; i >= 0; i--)
{
    xTrail[i] = x;
    yTrail[i] = y;
    trailDrift[i] = 0;
    trailIndex[i] = 0;
    trailFlash[i] = 0;
}

image_index = 0;
image_speed = 0.2;

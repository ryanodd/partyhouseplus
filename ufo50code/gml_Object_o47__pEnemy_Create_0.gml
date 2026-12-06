event_inherited();
enemypoint = 0;
hpdefault = 1;
hp = 1;
invincible = false;
debrisindex = -1;
debrisamount = 2;
state = 0;
statetimer = 0;
time = 0;
xsp = 0;
ysp = 0;
xspmax = 0;
yspmax = 0;
ugrav = 0;

if (x > 192)
    spawnSide = 1;
else
    spawnSide = -1;

bossNum = -1;
bigBoyNotif = false;
approachflash = 5;
shotcount = 0;
active = false;
killedByPlayer = false;
hit = false;
hitstun = 0;
hitstunTime = 3;
xx = x;
yy = y;
freezeOnHit = true;
passThroughDestroy = true;
basicMovement = true;
enterSound = false;
image_speed = 0.5;

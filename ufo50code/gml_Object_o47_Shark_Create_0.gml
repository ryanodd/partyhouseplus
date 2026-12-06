event_inherited();
depth = -200;
hpdefault = 70;
hp = hpdefault;

if (verify(o47_Control))
    enemypoint = o47_Control.POINTS_SHARK;

debrisindex = 15;
debrisamount = 1;
freezeOnHit = false;
basicMovement = false;
xspmax = 5;
yspmax = 1;

if (spawnSide == 1)
    xgoal = 320;
else
    xgoal = 64;

odd = -1;
shots = 0;
shotloop = 0;
shotloopend = 3;
alarm[0] = 90;
image_speed = 0;
image_xscale = spawnSide;

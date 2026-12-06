event_inherited();

if (verify(o47_Control))
    enemypoint = o47_Control.POINTS_OBAKE;

hpdefault = 7;
hp = hpdefault;
debrisamount = 1;
debrisindex = 7;
basicMovement = false;
xspmax = 3;
xsp = -xspmax * spawnSide;
xstop = 153.6 - (y * 1.5);
xaccl = -0.01 * spawnSide;
yspmax = 6;
image_xscale = -spawnSide;
image_speed = 0.125;
depth++;

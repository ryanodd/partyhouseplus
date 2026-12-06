event_inherited();

if (verify(o47_Control))
    enemypoint = o47_Control.POINTS_HELICOPTER;

debrisindex = 3;
hpdefault = 10;
hp = hpdefault;
xspmax = 3;
xsp = -xspmax * spawnSide;
xstop = 128 - y;
xaccl[0] = -0.01 * spawnSide;
xaccl[2] = -0.02 * spawnSide;
yaccl[1] = 0.01;
yaccl[2] = 0.02;
yacclmax[1] = 1;
yspmax = 6;
shotcount = 0;
image_xscale = spawnSide;

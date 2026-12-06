event_inherited();

if (verify(o47_Control))
    enemypoint = o47_Control.POINTS_FIGHTER;

debrisindex = 0;
hpdefault = 3;
hp = hpdefault;
xspmax = 3;
xsp = -xspmax * spawnSide;
movepat = 0;
xstop = 80;
xaccl[0] = -0.01 * spawnSide;
xaccl[2] = -0.02 * spawnSide;
yaccl[1] = 0.01;
yaccl[2] = 0.02;
yacclmax[1] = 1;
yspmax = 6;

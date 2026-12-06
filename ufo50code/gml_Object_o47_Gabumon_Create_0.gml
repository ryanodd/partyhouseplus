event_inherited();

if (verify(o47_Control))
    enemypoint = o47_Control.POINTS_GABUMON;

hpdefault = 3;
hp = hpdefault;
basicMovement = false;

if (verify(oPlayer))
    dir = point_direction(oPlayer.x, oPlayer.y, x, y) - 180;
else
    dir = 0;

time = 1;
image_xscale = spawnSide;
image_speed = 0.1;

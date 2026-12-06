event_inherited();

if (verify(o47_Control))
    enemypoint = o47_Control.POINTS_MAGNEN;

hpdefault = 7;
hp = hpdefault;
debrisindex = 8;
debrisamount = 2;
basicMovement = false;

if (verify(oPlayer))
    direction = point_direction(x, y, oPlayer.x, oPlayer.y);

maxsp = 2;
motion_add(90, maxsp);
imin = false;
escape = 0;

for (var i = 12; i >= 0; i--)
{
    xTrail[i] = x;
    yTrail[i] = y;
}

image_speed = 0.1;

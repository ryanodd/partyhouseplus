event_inherited();
depth = 600;
hpdefault = 150;
hp = hpdefault;
basicMovement = false;
passThroughDestroy = false;
destroyOnScreenClear = false;
bossNum = 1;
deathexplosions = 0;
lastexplosion = 0;
death = 0;
ysp = 1;
pysp = ysp;
yspmax = 5;
landframe = 0;
y = -160;
yy = y;
ugrav = 0.05;
initialdrop = 1;
sonnum = 4;

for (var i = 0; i < sonnum; i++)
{
    mySon[i] = instance_create(x, y, o47_BossSphereSon);
    
    with (mySon[i])
        image_index = 0;
}

sondir = 360 / sonnum;
image_speed = 0;
damageTier = 2;

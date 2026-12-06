event_inherited();
depth = 10000;
basicMovement = false;
passThroughDestroy = false;
destroyOnScreenClear = false;
bossNum = 0;
deathexplosions = 0;
lastexplosion = 0;
death = 0;
turretanglesin = 0;
x = room_width / 2;
y = -100;
bulletShotCount = 0;

with (o47_Control)
    zeppelinAppear = 1;

boyCenter = instance_create(x, y + 21, o47_ZeppelinTurret);
boyLeft = instance_create(x - 80, y + 21, o47_ZeppelinTurret);
boyRight = instance_create(x + 80, y + 21, o47_ZeppelinTurret);
main = instance_create(x, y, o47_ZeppelinMain);
alarm[0] = 420;
alarm[1] = 10;
recw = 1;
rech = 1;

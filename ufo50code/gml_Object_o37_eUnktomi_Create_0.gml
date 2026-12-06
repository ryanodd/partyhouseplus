event_inherited();
hp = 60;
damage = 60;
hopper = true;
hopSpeedMax = 6;
readyToDie = false;
shootType = 12;
z = 0;
zVel = 0;

if (o37_Game.spider == 1)
    instance_destroy();

if (!instance_exists(o37_UnktomiShadow))
    instance_create(x, y + 8, o37_UnktomiShadow);

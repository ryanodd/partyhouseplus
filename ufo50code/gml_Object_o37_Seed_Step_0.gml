if (atRest)
    exit;

if (zVel > -4)
    zVel -= grav;

z += zVel;

if (z <= 0)
{
    speed = approach(speed, 0, 0.5);
    
    if (abs(zVel) < 1)
    {
        z = 0;
        zVel = 0;
        atRest = true;
        numPlants = instance_number(o37_Plant);
        j = floor(numPlants / 10);
        i = numPlants - (j * 10);
        instance_create(144 + (i * 16), 128 + (j * 16), o37_Plant);
        instance_destroy();
    }
    else
    {
        zVel = -zVel * 0.5;
    }
}

if (!verify(o03_Mas))
    exit;

dir += 10;
siz = ttime * 8;

if (ttime > 0)
{
    ttime--;
}
else
{
    var ufo = instance_create(x, y, o03_Ufo);
    ufo.state = 0;
    ufo.fuelUse = o03_Mas.ufoFuelUse;
    instance_destroy();
}

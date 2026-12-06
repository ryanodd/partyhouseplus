event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (!spawnCars)
{
    if (speed != 0)
    {
        for (var i = 3; i >= 0; i--)
        {
            car[i] = instance_create(x + 24 + (16 * i), y, o46_eTrainCar);
            car[i].num = i;
            car[i].dad = id;
            car[i].state = 0;
            car[i].tShoot = 70 + (i * 10);
            spawnCars = true;
        }
    }
}

if (t++ >= 10)
{
    t = 0;
    
    if (yDrawOffset == 0)
        yDrawOffset = 1;
    else
        yDrawOffset = 0;
}

var carO = instance_place(x, y, o46_eTrainCar);

if (carO)
{
    with (carO)
    {
        worth = 0;
        soft = true;
        scr46_eDamage(99, 0);
    }
}

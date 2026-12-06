if (!verify(target))
{
    instance_destroy();
    exit;
}

if (tFlash++ >= 30)
    tFlash = 0;

xx[0] = target.x;
yy[0] = target.y;

for (var i = delay; i > 0; i--)
{
    xx[i] = xx[i - 1];
    yy[i] = yy[i - 1];
}

sine = scrWrap(sine + 10, 360);
ys += (dsin(sine) * 0.75);
x = xx[delay];
y = floor(yy[delay] + ys);

if (state == 0)
{
    if (point_distance(x, y, target.x, target.y) >= range)
    {
        t = 0;
    }
    else if (t++ >= 5)
    {
        sprite_index = s03_eGhostB;
        t = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (tDrain++ >= 10)
    {
        tDrain = 0;
        
        if (target.fuel > 0)
        {
            dFlash = 1;
            
            with (target)
            {
                fuel -= 10;
                fuel = ceil(fuel / 10) * 10;
                fuel = max(fuel, 0);
                fuelDist = 1;
                
                if (fuel > 0)
                {
                    with (o03_Mas)
                        scrSfx(soundFuelLeech, 60);
                }
                else
                {
                    with (o03_Mas)
                        scrSfx(soundNoFuel, 60);
                }
            }
        }
    }
    
    if (point_distance(x, y, target.x, target.y) < range)
    {
        t = 0;
    }
    else if (t++ >= 5)
    {
        sprite_index = s03_eGhost;
        t = 0;
        state = 0;
    }
}

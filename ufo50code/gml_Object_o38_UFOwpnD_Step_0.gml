var xm = lengthdir_x(1, 90 - (90 * xdir));
var ym = lengthdir_y(2, -(90 * ydir));
xx += xm;
yy += ym;
x = round(xx);
y = round(yy);
var wall1 = instance_place(xx + xm, yy, oBlockPar);
var wall2 = instance_place(xx, yy + ym, oBlockPar);

if (verify(wall1))
{
    if (scrOnScreenEx(0))
    {
        with (o38_Mas)
            scrSfx(soundUFOLaserShotBounce, 35);
    }
    
    xdir *= -1;
    bnce++;
    blink = 2;
}

if (verify(wall2))
{
    if (scrOnScreenEx(0))
    {
        with (o38_Mas)
            scrSfx(soundUFOLaserShotBounce, 35);
    }
    
    ydir *= -1;
    bnce++;
    blink = 2;
}

var e = instance_place(x, y, oEnemy);

if (verify(e))
{
    var ehit = true;
    
    for (var i = 0; i < elistSiz; i++)
    {
        if (e == elist[i])
        {
            ehit = false;
            break;
        }
    }
    
    if (ehit)
    {
        elist[elistSiz] = e;
        elistSiz++;
        blink = 2;
        
        with (e)
            scrUFOeDamageB(1, 0);
    }
}

if (bnce >= 6)
    instance_destroy();

if (t++ >= 120)
    instance_destroy();

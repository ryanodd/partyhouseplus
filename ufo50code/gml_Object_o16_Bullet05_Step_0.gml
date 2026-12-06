var xm = lengthdir_x(0.6, 90 - (90 * xdir));
var ym = lengthdir_y(1.2, -(90 * ydir));
xx += xm;
x = round(xx);
yy += ym;
y = round(yy);
var wall1 = instance_place(xx + xm, yy, oBlockPar);
var wall2 = instance_place(xx, yy + ym, oBlockPar);

if (wall1)
{
    if (wall1.object_index != o16_SoftplatA)
    {
        xdir *= -1;
        bnce++;
        blink = 2;
    }
}

if (wall2)
{
    if (wall2.object_index != o16_SoftplatA)
    {
        ydir *= -1;
        bnce++;
        blink = 2;
    }
}

if (bnce >= 6)
    instance_destroy();

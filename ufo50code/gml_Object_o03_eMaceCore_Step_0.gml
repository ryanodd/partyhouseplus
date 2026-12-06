rot += rspeed;

if (rot < 0)
    rot += 360;
else if (rot > 360)
    rot -= 360;

for (i = 0; i < maceNum; i++)
{
    if (instance_exists(unit[i]))
    {
        unit[i].x = xx + lengthdir_x(wid, rot + ((360 / maceNum) * i));
        unit[i].y = yy + lengthdir_y(wid, rot + ((360 / maceNum) * i));
    }
}

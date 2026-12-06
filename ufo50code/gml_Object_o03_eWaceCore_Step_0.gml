rot = scrWrap(rot + rspeed, 360);

if (anim > 0)
    anim--;
else
    anim = 4;

for (var i = 0; i < maceNum; i++)
{
    if (verify(unit[i]))
    {
        if (anim == 0)
            unit[i].image_index++;
        
        var _deg = (360 / maceNum) * i;
        unit[i].x = xx + lengthdir_x(wid, rot + _deg);
        unit[i].y = yy + lengthdir_y(wid, rot + _deg);
    }
    else if (t[i]++ >= 180)
    {
        t[i] = 0;
        var _x = xx + lengthdir_x(wid, rot + (i * 90));
        var _y = yy + lengthdir_y(wid, rot + (i * 90));
        unit[i] = instance_create(_x, _y, o03_eWaceUnit);
        unit[i].dangerous = false;
        unit[i].life = -1;
    }
}

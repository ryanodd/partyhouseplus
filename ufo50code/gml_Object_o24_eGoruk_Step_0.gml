if (activeState == STATE_FROZEN)
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state >= 10 && !scrOnScreenDefined(_xview, _yview, 0))
    exit;

if (activeState == STATE_INACTIVE)
{
    if (_xview == 8832 && _yview == 1568)
    {
        with (o24_Mas)
        {
            currZone = UnknownEnum.Value_7;
            scrBGM(zoneBgm[currZone]);
        }
        
        activeState = STATE_ACTIVE;
        dir = 270;
        spd = 2;
        state++;
    }
}

if (state == 1)
{
    if (y >= (_yview + 32))
    {
        t = 600;
        invincible = 0;
        state = 20;
    }
}

if (state == 10)
{
    var r = scrIRandomRange(0, 1);
    
    if (r == 0)
    {
        dir = scrIRandomRange(0, 23) * 15;
        
        if (verify(oPlayer))
        {
            dir = point_direction(x, y, oPlayer.x, oPlayer.y + 16);
            dir = scrQuantize(dir, 15);
        }
        
        state = 20;
    }
    else if (r == 1)
    {
        dir = scrIRandomRange(0, 11) * 30;
        spd = 2;
        state = 30;
    }
}
else if (state == 20)
{
    t++;
    
    if (t < 300)
    {
        if (spd < 2)
            spd += 0.015;
    }
    else if (spd > 0.1)
    {
        spd *= 0.98;
    }
    else
    {
        t = 0;
        spd = 0;
        state = 10;
    }
}
else if (state == 30)
{
    spd *= 0.96;
    
    if (spd < 0.1)
    {
        spd = 0;
        state = 10;
    }
}

if (spd > 0)
{
    xx += lengthdir_x(spd, dir);
    yy += lengthdir_y(spd, dir);
    
    if (state >= 10)
    {
        if (xx < (_xview + 16) || xx > ((_xview + 384) - 16))
            dir = point_direction(0, 0, lengthdir_x(-10, dir), lengthdir_y(10, dir));
        
        if (yy < (_yview + 16) || yy > ((_yview + 216) - 16))
            dir = point_direction(0, 0, lengthdir_x(10, dir), lengthdir_y(-10, dir));
    }
}

if ((plife - life) >= 50)
{
    plife = life;
    
    if (verify(oPlayer))
    {
        dir = point_direction(oPlayer.x, oPlayer.y + 16, x, y) + scrChoose(-45, 45);
        dir = scrQuantize(dir, 15);
        dir = scrWrap(dir, 360);
        spd = 3;
        state = 30;
    }
}

ysin += 2;
ysin = scrWrap(ysin, 360);
ys += (dsin(ysin) * 0.1);
x = floor(xx);
y = floor(yy + ys);
nsin++;
nsin = scrWrap(nsin, 360);
nsiz += (dsin(nsin) * 0.4);
nrot += nspd;
nrot = scrWrap(nrot, 360);

for (var i = 0; i < 6; i++)
{
    if (instance_exists(node[i]))
    {
        if (node[i].attached)
        {
            node[i].x = round(x + lengthdir_x(nsiz, (i * 60) + nrot));
            node[i].y = round(y + lengthdir_y(nsiz, (i * 60) + nrot));
            node[i].depth = depth + sign(y - node[i].y);
        }
    }
}

enum UnknownEnum
{
    Value_7 = 7
}

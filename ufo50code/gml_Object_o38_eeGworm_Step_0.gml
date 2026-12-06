if (state == 0)
{
    t++;
    
    if (t < 45)
    {
        exit;
    }
    else
    {
        t = 0;
        life = 1;
        damageValue = 3;
        
        for (var i = 0; i < 3; i++)
        {
            body[i] = instance_create(x, y, o38__hazard);
            body[i].damageValue = 3;
            body[i].sprite_index = s38_eeGwormBody;
            body[i].image_speed = 0;
            body[i].image_index = i;
            body[i].depth = depth + i;
        }
        
        state = 10;
    }
}
else if (state == 10)
{
    if (t++ >= 60)
    {
        t = 0;
        var r = scrIRandomRange(0, 6);
        
        if (r == 0 || r == 1)
        {
            sineModOn = false;
            state = 11;
        }
        else if (r == 2 || r == 3)
        {
            sineSpd = scrChoose(1, 3, 5);
        }
        else if (r == 4)
        {
            state = 12;
        }
    }
}
else if (state == 11)
{
    if (t++ >= 90)
    {
        t = 0;
        sineModOn = true;
        state = 10;
    }
}
else if (state == 12)
{
    if (instance_exists(oPlayer))
    {
        var pdir = point_direction(x, y, oPlayer.x, oPlayer.y);
        var pdiff = angle_difference(dir, pdir);
        dir -= clamp(pdiff * 0.05, -4, 4);
    }
    
    if (t++ >= 90)
    {
        t = 0;
        state = 10;
    }
}

if (sineModOn)
    sine = scrWrap(sine + sineSpd, 360);

dir += (dsin(sine) * 2);
dir = scrWrap(dir, 360);
xx += lengthdir_x(2, dir);
yy += lengthdir_y(2, dir);

if (xx < camera_get_view_x(view_get_camera(0)))
    xx += 384;
else if (xx > (camera_get_view_x(view_get_camera(0)) + 384))
    xx -= 384;

if (yy < camera_get_view_y(view_get_camera(0)))
    yy += 216;
else if (yy > (camera_get_view_y(view_get_camera(0)) + 216))
    yy -= 216;

x = floor(xx);
y = floor(yy);
var rdir = round(dir / 45);

if (rdir == 0)
{
    image_index = 2;
    face = 1;
}
else if (rdir == 1)
{
    image_index = 3;
    face = 1;
}
else if (rdir == 2)
{
    image_index = 4;
    face = 1;
}
else if (rdir == 3)
{
    image_index = 3;
    face = -1;
}
else if (rdir == 4)
{
    image_index = 2;
    face = -1;
}
else if (rdir == 5)
{
    image_index = 1;
    face = -1;
}
else if (rdir == 6)
{
    image_index = 0;
    face = 1;
}
else
{
    image_index = 1;
    face = 1;
}

for (var i = 15; i > 0; i--)
{
    xb[i] = xb[i - 1];
    yb[i] = yb[i - 1];
}

xb[0] = x;
yb[0] = y;

for (var i = 0; i < 3; i++)
{
    var j = (i + 1) * 5;
    var _x = xb[j];
    var _y = yb[j];
    
    with (body[i])
    {
        x = _x;
        y = _y;
    }
}

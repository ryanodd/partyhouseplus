if (!init)
{
    if (num == 0)
    {
        xEx = -32;
        yEx = -16;
    }
    else if (num == 1)
    {
        xEx = 0;
        yEx = -24;
    }
    else if (num == 2)
    {
        xEx = 32;
        yEx = -16;
    }
    
    init = true;
}

if (activeState == STATE_INACTIVE || activeState == STATE_FROZEN)
    exit;

if (stretch < 1)
    stretch += 0.02;

if (state == 0)
{
    if (t-- <= 0)
    {
        t = 0;
        image_index = 1;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 15)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            with (o24_Mas)
                scrSfx(soundTriyeShot, 50, false, false);
            
            var bdir = point_direction(x, y, oPlayer.x, oPlayer.y);
            
            if (bdir < 90)
                bdir = 360;
            
            bdir = round(bdir / 15) * 15;
            bdir = clamp(bdir, 210, 330);
            var b = instance_create(x, y, o24_eBullet10);
            b.direction = bdir;
            b.speed = 1.5;
        }
        
        state = 2;
    }
}
else if (state == 2)
{
    if (t++ >= 30)
    {
        t = scrIRandomRange(2, 8) * 30;
        image_index = 0;
        state = 0;
    }
}

if (x < ((xBase + xEx) - 4))
{
    xsp += acc;
}
else if (x > (xBase + xEx + 4))
{
    xsp -= acc;
}
else
{
    xsp *= 0.92;
    
    if (abs(xsp) < 0.05)
        xsp = 0;
}

if ((y - ys) < ((yBase + yEx) - 4))
{
    ysp += acc;
}
else if ((y - ys) > (yBase + yEx + 4))
{
    ysp -= acc;
}
else
{
    ysp *= 0.92;
    
    if (abs(ysp) < 0.05)
        ysp = 0;
}

ysin -= 5;
ysin = scrWrap(ysin, 360);
ys = dsin(ysin) * 2;
xx += xsp;
yy += ysp;
yy = max(yy, camera_get_view_y(view_get_camera(0)) + 24);
x = floor(xx);
y = floor(yy + ys);
var distNeck = point_distance(xBase, yBase, x, y);

for (var i = 0; i < 4; i++)
{
    var curveOff = 0;
    
    if (i == 1)
        curveOff = 0.3;
    else if (i == 2)
        curveOff = 0.5;
    else if (i == 3)
        curveOff = 0.4;
    
    xNode[i] = round(lerp(xBase, x, i * (stretch * 0.25)));
    yNode[i] = lerp(yBase, y, i * (stretch * 0.25));
    yNode[i] += round(max(48 - distNeck, 0) * curveOff * stretch);
}

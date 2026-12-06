event_inherited();

if (state == 0)
{
    if (ysp > -1)
    {
        ysp *= 1.1;
        ysp = max(ysp, -1);
    }
    
    var p = scr34_playerfind(x, y);
    
    if (p != -1)
    {
        if (p.x < x)
            face = -1;
        else
            face = 1;
    }
    
    p = collision_rectangle(camera_get_view_x(view_get_camera(0)), yy - 6, camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, oPlayer, 0, 1);
    
    if (p)
    {
        if (p.x < x)
            face = -1;
        else
            face = 1;
        
        state++;
    }
}
else if (state == 1)
{
    if (abs(xsp) < abs(face * 2))
        xsp += (face * 0.05);
    
    if (ysScale < 1.5)
    {
        ysScale += 0.02;
        ysScale = min(ysScale, 1.5);
    }
    
    if (abs(ysp) > 0.05)
        ysp *= 0.95;
    else
        ysp = 0;
}

ysin = scrWrap(ysin - 8, 360);
ys += (dsin(ysin) * ysScale);
scrMovX(xsp);
yy += ysp;
y = floor(yy + ys);

if (!scrOnScreenEx(0))
    instance_destroy();

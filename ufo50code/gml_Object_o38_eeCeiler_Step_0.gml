event_inherited();

if (!active)
{
    exit;
}
else if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (abs(x - oPlayer.x) < 64)
        {
            ysp = 4;
            image_speed = 0.2;
            state++;
        }
    }
}
else if (state == 1)
{
    ysp -= 0.1;
    scrMovY(ysp);
    
    if (place_meeting(x, y + 1, oBlockPar) || ysp <= 0)
    {
        yface = 1;
        risen = false;
        state++;
    }
}
else if (state == 2)
{
    sine += 3;
    
    if (sine > 360)
        sine -= 360;
    
    ysin = sin(degtorad(sine)) * 0.4;
    
    if (instance_exists(oPlayer))
        dir = round(point_direction(x, y - ysin, oPlayer.x, oPlayer.y + 4) / 30) * 30;
    
    xsp = lengthdir_x(0.5, dir);
    ysp = lengthdir_y(0.5, dir);
    scrMovX(xsp);
    scrMovY(ysp + ysin);
}

if (y > (camera_get_view_y(view_get_camera(0)) + 224))
    instance_destroy();

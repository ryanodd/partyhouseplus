if (tStun > 0)
{
    tStun--;
    exit;
}

xsp += 0.005;
xx += (xsp * xdir);

if (xdir == -1)
    x = floor(xx);
else
    x = ceil(xx);

if (state == 0)
{
    visible = true;
    depth--;
    yy += ysp;
    y = round(lerp(40, yy, t / 90));
    t++;
    
    if (t == 60)
    {
        image_index = 1;
    }
    else if (t == 80)
    {
        image_index = 2;
        invincible = 0;
        state = 1;
    }
}

if (state == 1)
{
    depth = -(y - camera_get_view_y(view_get_camera(0)));
    yy += ysp;
    y = floor(yy);
    tAnim = ++tAnim % 8;
    
    if (tAnim == 0)
        image_index = scrWrapRange(image_index + 1, 2, 4);
}

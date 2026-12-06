depth = -(y - camera_get_view_y(view_get_camera(0)) - tDrop) + 50;

if (state == 0)
{
    t = ++t % 20;
    
    if (t == 0)
        state = 1;
}
else if (state == 1)
{
    if (tDrop > 0)
        tDrop -= 3;
    else
        state = 2;
}
else
{
    if (tBlink > 0)
        tBlink--;
    
    if (t++ >= 240)
    {
        instance_destroy();
        exit;
    }
}

if (!scr31_OnScreen(0, x + 8, y + 8))
    instance_destroy();

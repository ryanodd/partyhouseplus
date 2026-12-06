if (!init)
{
    if (global.g46_letters[num])
    {
        image_index++;
        trig = true;
    }
    
    init = true;
}

if (!trig)
{
    if (t++ >= 20)
    {
        t = 0;
        var xCheck = (x + 8) - 128;
        
        if (collision_rectangle(xCheck - 32, camera_get_view_y(view_get_camera(0)), xCheck + 32, camera_get_view_y(view_get_camera(0)) + 216, oPlayer, false, false))
        {
            var fx = scrFX(s46_Sparkle, 1, x + 8 + scrIRandomRange(-12, 12), y + 8 + scrIRandomRange(-12, 12));
            fx.depth = depth - 1;
        }
    }
}

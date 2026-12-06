if (!active)
    exit;

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (y <= oPlayer.y && scrOnScreenEx(0))
        {
            if (t++ == 60)
            {
                with (o38_Mas)
                    scrSfx(soundCorekShoot, 50, false, false);
                
                t = 0;
                image_index = 1;
                var xx = round(x + lengthdir_x(10, aim)) - (4 * face);
                var yy = round(y + lengthdir_y(10, aim)) + 2;
                var bul = instance_create(xx, yy, o38_eMissile);
                bul.direction = aim;
                state = 1;
            }
        }
        else
        {
            t = 0;
        }
    }
}
else if (state == 1)
{
    if (t++ == 180)
    {
        t = 0;
        state = 0;
    }
    
    if (t == 120)
        image_index = 0;
}

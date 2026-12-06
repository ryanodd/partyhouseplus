if (tStun > 0)
{
    tStun--;
    exit;
}

if (state == 0)
{
    if (t++ >= 120)
    {
        t = 0;
        
        if (scr31_OnScreen())
        {
            step = ++step % 2;
            image_index = 1;
            
            for (var i = 0; i < 4; i++)
            {
                var _dir = 90 * i;
                var xbul = x + lengthdir_x(12, _dir);
                var ybul = y + lengthdir_y(12, _dir);
                var bul = instance_create(xbul, ybul, o31_eBullet4);
                bul.direction = _dir;
                bul.speed = 1.5;
            }
            
            state = 1;
        }
    }
}
else if (state == 1)
{
    t = ++t % 10;
    
    if (t == 0)
    {
        image_index = 0;
        
        if (step == 1)
            t = 115;
        
        state = 0;
    }
}

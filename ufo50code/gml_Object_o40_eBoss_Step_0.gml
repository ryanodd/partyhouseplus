if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (oPlayer.state == 0)
        {
            var lad = instance_place(1440, 160, o40_Ladder);
            
            if (lad)
            {
                with (lad)
                    instance_destroy();
            }
            
            lad = instance_place(1440, 160, oCliff);
            
            if (lad)
            {
                with (lad)
                    instance_destroy();
            }
            
            instance_create(1440, 160, oBlockSq);
            tile_add(bg40_Traps, 16, 48, 16, 16, 1440, 160, 99);
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        scrSfx(sfx_mystery00, 71);
        state++;
    }
}
else if (state == 2)
{
    if (t++ == 60)
    {
        t = 30 * scrIRandomRange(6, 12);
        state = 10;
    }
}
else if (state == 10)
{
    if (tBul++ == 45)
    {
        tBul = 0;
        scrSfx(sfx_shot00, 50, false, false);
        
        for (i = -1; i < 2; i += 2)
        {
            var bul = instance_create(x + (16 * i), y + 16, o40__Projectile);
            bul.type = 0;
            bul.sprite_index = s40_Bullet2;
            bul.direction = 270;
            bul.speed = 2;
        }
    }
    
    x += dir;
    
    if (x <= x1 || x >= x2)
        dir *= -1;
    
    if (t > 0)
    {
        t--;
    }
    else if (round(x / 16) == (x / 16))
    {
        t = 0;
        scrSfx(sfx_warn01, 70);
        tBul = 0;
        state = 11;
    }
}
else if (state == 11)
{
    if (t++ == 60)
    {
        t = 0;
        state = 12;
    }
}
else if (state == 12)
{
    ysp += 0.2;
    y += ysp;
    
    if (y >= 144)
    {
        scrSfx(sfx_thud00, 70);
        y = 144;
        ysp = 0;
        state = 13;
    }
}
else if (state == 13)
{
    if (t++ >= 30)
    {
        t = 0;
        state = 14;
    }
}
else if (state == 14)
{
    ysp -= 0.2;
    y += ysp;
    
    if (y <= y1)
    {
        y = y1;
        ysp = 0;
        t = 30 * scrIRandomRange(6, 12);
        state = 10;
    }
}

if (state > 9)
{
    if (tGhost++ == 300)
    {
        tGhost = 0;
        var gDir = scrChoose(-1, 1);
        var gx;
        
        if (gDir == -1)
            gx = (camera_get_view_x(view_get_camera(0)) + 384) - 64 - 8;
        else
            gx = camera_get_view_x(view_get_camera(0)) + 64 + 8;
        
        var ghost = instance_create(gx, 130, o40_eGhost);
        ghost.face = gDir;
    }
}

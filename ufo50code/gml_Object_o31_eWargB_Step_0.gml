if (!init)
{
    var _yview = camera_get_view_y(view_get_camera(0));
    
    if (y < (_yview + 108))
    {
        y = (floor(_yview / 224) * 224) + 32;
        
        if (room == rm31_Elfazar_lv3)
            y += 16;
        
        depth = 150;
    }
    else
    {
        y = _yview + 192;
        sprite_index = s31_eWargBack;
        depth = 10;
    }
    
    yy = y;
    y = round(yy + ys + ye);
    visible = true;
    init = true;
}

if (state == 0)
{
    if (ye < 20)
        invincible = 0;
    
    if (ye > 0.5)
    {
        ye *= 0.92;
    }
    else
    {
        ye = 0;
        t = 120;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 150)
    {
        t = 0;
        var p = scr31_pFind(x, y, 1);
        
        if (p != -1)
        {
            image_speed = 1/3;
            image_index = floor(image_index);
            pdir = round(point_direction(x, y, p.x, p.y - 12));
            xc = round(x + lengthdir_x(10, pdir));
            yc = round(y + lengthdir_y(10, pdir));
            state = 2;
        }
    }
}

if (state < 2)
{
    ysine = scrWrap(ysine + 5, 360);
    ys += (sin(degtorad(ysine)) * 0.8);
    y = floor(yy + ys + ye);
}

if (state == 2)
{
    if (t++ >= 20)
    {
        t = scrChoose(-20, 0, 20);
        
        if (instance_number(o31_eBullet5) < 6)
        {
            with (o31_Mas)
                scrSfx(soundWargShoot, 50, false, false);
            
            for (var i = -1; i < 2; i += 2)
            {
                var bul = instance_create(xc, yc, o31_eBullet5);
                bul.side = i;
                bul.dir = pdir;
            }
        }
        
        image_speed = 0.2;
        image_index = floor(image_index);
        state = 1;
    }
}

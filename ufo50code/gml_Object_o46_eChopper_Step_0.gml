event_inherited();

if (state < 0)
    exit;

if (state == 0)
{
    if (photoed)
        photoed = false;
    
    x = camera_get_view_x(view_get_camera(0)) + xPos;
    sprite_index = s46_CloudDust;
    state++;
}
else if (state == 1)
{
    if (photoed)
        photoed = false;
    
    if (t++ == 90)
    {
        t = 0;
        var pp = scr46_ClosestPlayer(x, y);
        
        if (verify(pp))
        {
            if (x < pp.x)
                face = -1;
            else
                face = 1;
        }
        else
        {
            face = 1;
        }
        
        ysRate = 0.08;
        xsp = -0.5;
        y = yy;
        sprite_index = s46_eChopper;
        state++;
    }
}
else if (state == 2)
{
    if (photoed)
        exit;
    
    if (!shot)
    {
        if (ysp < 2)
        {
            shot = true;
            var pp = scr46_ClosestPlayer(x, y);
            
            if (verify(pp))
            {
                if ((face == 1 && pp.x < (x - 24)) || (face == -1 && pp.x > (x + 24)))
                    bDir = point_direction(x, y, pp.x, pp.y);
                else if (face == 1)
                    bDir = 180;
                else
                    bDir = 0;
            }
            else if (face == 1)
            {
                bDir = 180;
            }
            else
            {
                bDir = 0;
            }
            
            var bDir = round(bDir / 5) * 5;
            var bul = instance_create(x - (8 * face), y, o46_eBullet1);
            bul.speed = 3;
            bul.direction = bDir;
            bul.image_index = 5;
        }
    }
    
    if (ysp < 1)
    {
        if (ysRate > 0.01)
        {
            ysRate *= 0.95;
        }
        else
        {
            ysRate = 0;
            
            if (ysp < -0.15)
                ysp *= 0.98;
            else
                ysp = 0;
        }
    }
    
    xsp += 0.015;
    x -= xsp;
    ysp -= ysRate;
    y -= (ysp * yDir);
}

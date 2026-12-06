if (!active)
    exit;

if (t++ >= 2)
{
    t = 0;
    x += face;
    
    if (instance_place(x + (6 * face), y, oBlockPar) || !(instance_position(x + (9 * face), y + 16, oBlockPar) || instance_position(x + (9 * face), y + 16, oCliff)))
        face *= -1;
}

if (tShot++ >= 30)
{
    tShot = 0;
    
    if (scrIRandomRange(0, rshot) != 0)
    {
        rshot = max(rshot - 1, 0);
    }
    else
    {
        if (instance_number(o11_Bullet01) < 6 && scrOnScreenEx(1))
        {
            scrSfx(sfx_shot04, 40);
            
            for (var i = -1; i < 2; i++)
            {
                var b = instance_create(x, y + 12, o11_Bullet01);
                b.direction = 270 + (45 * i);
                b.speed = 0.5;
                b.sprite_index = s11_Bullet05;
                b.image_speed = 0;
                b.t = 155;
            }
        }
        
        rshot = 8;
    }
}

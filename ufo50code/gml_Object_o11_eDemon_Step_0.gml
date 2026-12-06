if (!active)
    exit;

sine += 2;
sine = scrWrap(sine, 360);
ysin += (dsin(sine) * 0.2);
y = round(yy + ysin);

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        var pCount = instance_number(oPlayer);
        
        for (var i = 0; i < pCount; i++)
        {
            var p = instance_find(oPlayer, i);
            
            if (p.x >= (camera_get_view_x(view_get_camera(0)) + 64))
            {
                t = 110;
                state = 10;
                break;
            }
        }
    }
}

if (state == 10)
{
    if (t++ >= 120)
    {
        scrSfx(sfx_shot03, 40);
        t = 0;
        
        if (offset == 0)
            offset = 1;
        else
            offset = 0;
        
        var b = instance_create(x, y + 24, o11_Bullet02);
        b.direction = 270;
        b.speed = 2;
        b.target = camera_get_view_y(view_get_camera(0)) + 128 + 8 + (16 * offset);
    }
    
    if (instance_exists(oPlayer))
    {
        var pCount = instance_number(oPlayer);
        
        for (var i = 0; i < pCount; i++)
        {
            var p = instance_find(oPlayer, i);
            
            if (p.x >= (x - 48))
            {
                scrSfx(sfx_transition01, 65);
                state++;
                break;
            }
        }
    }
}
else if (state == 11)
{
    ysp -= 0.05;
    yy += ysp;
    
    if (y < camera_get_view_y(view_get_camera(0)))
        instance_destroy();
}

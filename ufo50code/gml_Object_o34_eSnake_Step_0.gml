event_inherited();

if (state == 0)
{
    if (t < (80 / loopP))
    {
        t++;
    }
    else
    {
        t = 0;
        image_index = 1;
        y -= 8;
        state = 1;
    }
}
else if (state == 1)
{
    if (t < (20 / loopP))
    {
        t++;
    }
    else
    {
        t = 0;
        var p = scr34_playerfind(x, y);
        
        if (p != -1)
        {
            aim = point_direction(xA, yA, p.x, p.y);
            
            if (aim >= 110)
            {
                aim = 135;
                image_index = 0;
            }
            else if (aim > 70)
            {
                aim = 90;
                image_index = 1;
            }
            else
            {
                aim = 45;
                image_index = 2;
            }
        }
        
        if (step < 4)
        {
            step++;
        }
        else
        {
            step = 0;
            var xS = xA + lengthdir_x(8, aim);
            var yS = yA + lengthdir_y(8, aim);
            
            for (i = 0; i < 2; i++)
            {
                var bullet = instance_create(xS, yS, o34_eBullet2);
                bullet.speed = 2;
                bullet.direction = (aim - 15) + (30 * i);
            }
            
            state = 2;
        }
    }
}
else if (state == 2)
{
    if (t < 20)
    {
        t++;
    }
    else
    {
        t = 0;
        y += 8;
        aim = 90;
        image_index = 3;
        state = 0;
    }
}

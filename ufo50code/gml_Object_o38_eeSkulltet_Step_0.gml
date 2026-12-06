if (!init)
{
    if (!place_meeting(x - 16, y, oBlockPar))
    {
        face = -1;
        
        if (!place_meeting(x + 16, y, oBlockPar))
        {
            x += 16;
            xx += 16;
        }
    }
    else if (place_meeting(x, y, oBlockPar))
    {
        x += 16;
        xx += 16;
    }
    
    init = true;
}

event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 60)
    {
        t = 0;
        
        if (scrOnScreenEx(-16))
            state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 40)
    {
        t = 0;
        
        if (scrOnScreenEx(-16))
        {
            with (o38_Mas)
                scrSfx(soundSkulltetShoot, 50);
            
            while (dir == dirpre)
            {
                dir = 90 - (90 * face);
                dir -= ((15 + (20 * scrChoose(0, 1, 2))) * face);
            }
            
            dirpre = dir;
            var b = instance_create(x + (12 * face), y + 12, o38_Bullet10);
            b.speed = 2/3;
            b.direction = dir;
        }
        
        if (step++ >= 2)
        {
            step = 0;
            t = -210;
            state = 0;
        }
    }
}

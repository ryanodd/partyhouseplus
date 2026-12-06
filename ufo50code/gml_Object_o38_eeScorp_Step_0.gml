event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t-- <= 0)
    {
        t = 0;
        
        if (scrIRandom(3) == 0 || shotpre)
        {
            shotpre = false;
            
            if (place_meeting(x - 1, y, oBlockPar) || !(position_meeting(x - 24, y + 8, oBlockPar) || position_meeting(x - 24, y + 8, oCliff)))
                dir = 1;
            else if (place_meeting(x + 1, y, oBlockPar) || !(position_meeting(x + 24, y + 8, oBlockPar) || position_meeting(x + 24, y + 8, oCliff)))
                dir = -1;
            else
                dir = scrChoose(-1, 1);
            
            if (verify(oPlayer))
            {
                if (oPlayer.x < x)
                    face = -1;
                else
                    face = 1;
            }
            
            state = 1;
        }
        else if (x > camera_get_view_x(view_get_camera(0)))
        {
            shotpre = true;
            image_index = 2;
            state = 2;
        }
        else
        {
            shotpre = false;
            t = 10;
        }
    }
}
else if (state == 1)
{
    var xoff = min(dir, 0);
    
    if (!place_meeting(x + dir, y, oBlockPar) && (position_meeting(x + (16 * dir) + xoff, y + 8, oBlockPar) || position_meeting(x + (16 * dir) + xoff, y + 8, oCliff)))
        x += dir;
    
    if ((t % 6) == 0)
    {
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
    }
    
    if (t++ >= 31)
    {
        t = scrChoose(10, 20, 30);
        state = 0;
    }
}
else if (state == 2)
{
    if (t++ >= 30)
    {
        with (o38_Mas)
            scrSfx(soundScorpShoot, 50, false, false);
        
        t = 0;
        image_index = 3;
        
        for (var i = 0; i < 3; i++)
        {
            var b = instance_create(x, y - 16, o38_Bullet01);
            b.direction = 90 - (90 * face);
            b.speed = 4 - (i * 0.5);
            b.t = 60;
            b.sprite_index = s38_Bullet09;
            b.image_xscale = face;
        }
        
        state++;
    }
}
else if (state == 3)
{
    t++;
    
    if (t == 8)
        image_index = 2;
    
    if (t >= 30)
    {
        t = 0;
        image_index = 0;
        
        if (place_meeting(x - 1, y, oBlockPar) || !(position_meeting(x - 24, y + 8, oBlockPar) || position_meeting(x - 24, y + 8, oCliff)))
            dir = 1;
        else if (place_meeting(x + 1, y, oBlockPar) || !(position_meeting(x + 24, y + 8, oBlockPar) || position_meeting(x + 24, y + 8, oCliff)))
            dir = -1;
        else
            dir = scrChoose(-1, 1);
        
        state = 1;
    }
}

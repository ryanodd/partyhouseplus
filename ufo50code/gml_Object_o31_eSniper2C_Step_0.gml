if (!init)
{
    y++;
    
    if (position_meeting(x + 16, y - 8, oBlockPar))
    {
        face = -1;
        x += 3;
    }
    else
    {
        x -= 3;
    }
    
    init = true;
}

if (tStun > 0)
{
    tStun--;
    exit;
}

if (state == 1)
{
    if (t < 90)
    {
        t++;
    }
    else if (y > (camera_get_view_y(view_get_camera(0)) + 24) && x >= (camera_get_view_x(view_get_camera(0)) + 80) && instance_exists(oPlayer))
    {
        t = 0;
        image_index = 1;
        invincible = 0;
        dangerous = true;
        visible = true;
        shotNum = scrChoose(1, 2);
        state++;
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
        
        if (step < shotNum)
        {
            step++;
            
            if (instance_exists(oPlayer))
            {
                var bomb = instance_create(x, y, o31_eBomb);
                
                if (face == 1)
                    bomb.dir = scrIRandomRange(270, 330);
                else
                    bomb.dir = scrIRandomRange(210, 270);
                
                bomb.mSpeed = scrRandomRange(0.4, 0.8);
                bomb.depth = depth - 10;
            }
        }
        else
        {
            step = 0;
            state++;
        }
    }
}
else if (state == 3)
{
    if (t++ == 20)
    {
        t = 0;
        invincible = 2;
        dangerous = false;
        visible = false;
        image_index = 0;
        state = 1;
    }
}

if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;

if (state == 0)
{
    if (x < camera_get_view_x(view_get_camera(0)))
    {
        faceLeft = false;
        direction = rand(0, 40) - 20;
    }
    else
    {
        direction = rand(180, 220) - 20;
    }
    
    speed = 2;
    miscCount = 40;
    state = 1;
}
else if (state == 1)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        speed = 0;
        miscCount = 20;
        state = 2;
    }
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
        
        if (miscCount == 10)
        {
            with (instance_create(x, y, o17_geeUfoShot))
            {
                type = rand(1, 3);
                
                if (type == 0)
                    direction = 0;
                else if (type == 1)
                    direction = 45;
                else if (type == 2)
                    direction = 90;
                else if (type == 3)
                    direction = 135;
                else
                    direction = 180;
            }
        }
    }
    else if (leaveCount == 0)
    {
        if (x < (camera_get_view_x(view_get_camera(0)) + 184))
            direction = 180;
        else
            direction = 0;
        
        speed = 2;
        state = 3;
    }
    else
    {
        if (faceLeft)
        {
            if (y < ((camera_get_view_y(view_get_camera(0)) + 216) - 96))
                direction = rand(220, 250);
            else
                direction = rand(110, 140);
        }
        else if (y < ((camera_get_view_y(view_get_camera(0)) + 216) - 96))
        {
            direction = rand(290, 320);
        }
        else
        {
            direction = rand(40, 70);
        }
        
        speed = 2;
        miscCount = 40;
        state = 1;
    }
}

if (faceLeft && x < (camera_get_view_x(view_get_camera(0)) - 16))
    instance_destroy();

if (!faceLeft && x > (camera_get_view_x(view_get_camera(0)) + 384 + 16))
    instance_destroy();

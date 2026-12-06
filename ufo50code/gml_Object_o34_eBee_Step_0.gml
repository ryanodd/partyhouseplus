if (state == 0)
{
    if (global.halfTime == 0)
    {
        if (mSpeed == 2)
        {
            if (step++ == 31)
                mSpeed = 3;
        }
        else
        {
            var p = scr34_playerfind(x, y);
            
            if (p != -1)
            {
                if (p.x > (x + 8))
                {
                    if (p.y < (y + 4))
                        y--;
                    else if (p.y > (y + 4))
                        y++;
                }
                else
                {
                    state++;
                }
            }
        }
        
        x += mSpeed;
    }
}
else if (state == 1)
{
    mSpeed += 0.1;
    x += (mSpeed * 0.5);
}

if (x > (camera_get_view_x(view_get_camera(0)) + 384))
    instance_destroy();

depth = -((yy + 2) - camera_get_view_y(view_get_camera(0)));

if (state == 0)
{
    ySpeed += 0.1;
    var xT = lengthdir_x(mSpeed, dir);
    var yT = lengthdir_y(mSpeed, dir);
    
    if (hitoss)
    {
        x += xT;
        yy += yT;
    }
    else
    {
        var wall = instance_place(x + xT, yy, oBlockPar);
        var bnce = false;
        
        if (wall)
        {
            if (wall.object_index != o31_SoftWall)
            {
                dir = point_direction(x, y, x - xT, y + yT);
                bnce = true;
            }
        }
        
        if (!bnce)
            x += xT;
        
        wall = instance_place(x, yy + yT, oBlockPar);
        bnce = false;
        
        if (wall)
        {
            if (wall.object_index != o31_SoftWall)
            {
                dir = point_direction(x, y, x + xT, y - yT);
                bnce = true;
            }
        }
        
        if (!bnce)
            yy += yT;
    }
    
    y = yy + yDif;
    
    if ((yDif + ySpeed) < 0)
    {
        yDif += ySpeed;
    }
    else
    {
        hitoss = false;
        
        if (instance_place(x, y, o31_Pit))
        {
            instance_destroy();
            exit;
        }
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
        
        y = yy;
        mSpeed *= 0.7;
        
        if (ySpeed > 0.8)
        {
            ySpeed = -(ySpeed * 0.6);
        }
        else
        {
            ySpeed = 0;
            state = 1;
        }
    }
}
else if (state == 1)
{
    t++;
    
    if (t < (timer * 2))
    {
        if (t >= timer)
        {
            if (t2 < 3)
            {
                t2++;
            }
            else
            {
                t2 = 0;
                image_index += 2;
            }
        }
    }
    else
    {
        with (o31_Mas)
            scrSfx(soundExplosion[scrIRandom(2)], 50, false, false);
        
        x = scrQuantize(x, 16);
        y = scrQuantize(y, 16);
        instance_create(x, y, o31_Explosion);
        instance_destroy();
    }
}

if (!scr31_OnScreen())
    instance_destroy();

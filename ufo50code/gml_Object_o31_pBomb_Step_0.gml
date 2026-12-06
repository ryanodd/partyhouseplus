var _xview = camera_get_view_x(view_get_camera(0));

if (x < (_xview + 48) || x > ((_xview + 384) - 48))
{
    instance_destroy();
    exit;
}

var _yview = camera_get_view_y(view_get_camera(0));

if (y < _yview || y > (_yview + 216))
{
    instance_destroy();
    exit;
}

depth = -((yy + 2) - _yview);

if (state == 0)
{
    ySpeed += 0.1;
    var xT = lengthdir_x(mSpeed, dir);
    var yT = lengthdir_y(mSpeed, dir);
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
    
    y = yy + yDif;
    
    if ((yDif + ySpeed) < 0)
    {
        yDif += ySpeed;
    }
    else
    {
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
        
        if (ySpeed > 0.8)
        {
            ySpeed = -(ySpeed * 0.4);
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
        x = scrQuantize(x, 16);
        y = scrQuantize(y, 16);
        var _explosion = instance_create(x, y, o31_pExplosion);
        _explosion.num = num;
        instance_destroy();
    }
}

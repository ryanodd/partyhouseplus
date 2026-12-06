event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 312))
    exit;

obj = instance_place(x, y, o26__FaceLeft);

if (instance_exists(obj))
{
    direction = 315;
    speed = speedMax;
    
    with (obj)
        instance_destroy();
}

if (speed == 0)
{
    if (o26__Game.state == 0 && !instance_exists(o26_BigBall) && x < (camera_get_view_x(view_get_camera(0)) + 384))
        speed = speedMax;
}
else
{
    var _wall = instance_place(x, y, o26__Wall);
    
    if (verify(_wall))
    {
        if (_wall.object_index == o26_WallSide)
        {
            if (hspeed > 0 && x < _wall.x)
                hspeed = -hspeed;
            else if (hspeed < 0 && x > _wall.x)
                hspeed = -hspeed;
        }
        else if (_wall.object_index == o26_WallTop)
        {
            if (vspeed > 0 && y < _wall.y)
                vspeed = -vspeed;
            else if (vspeed < 0 && y > _wall.y)
                vspeed = -vspeed;
        }
        else
        {
            var _checky = true;
            var _n = 0;
            
            if (hspeed > 0)
            {
                if (!place_meeting(x - abs(hspeed), y, o26__Wall))
                {
                    hspeed = -hspeed;
                    
                    for (_n = 0; place_meeting(x, y, o26__Wall) && _n < 2; _n += 1)
                        x -= 1;
                }
            }
            else if (hspeed < 0)
            {
                if (!place_meeting(x + abs(hspeed), y, o26__Wall))
                {
                    hspeed = -hspeed;
                    
                    for (_n = 0; place_meeting(x, y, o26__Wall) && _n < 2; _n += 1)
                        x += 1;
                }
            }
            
            if (_checky && place_meeting(x, y, o26__Wall))
            {
                if (vspeed > 0)
                {
                    if (!place_meeting(x, y - abs(vspeed), o26__Wall))
                    {
                        vspeed = -vspeed;
                        
                        for (_n = 0; place_meeting(x, y, o26__Wall) && _n < 2; _n += 1)
                            y -= 1;
                    }
                }
                else if (vspeed < 0)
                {
                    if (!place_meeting(x, y + abs(vspeed), o26__Wall))
                    {
                        vspeed = -vspeed;
                        
                        for (_n = 0; place_meeting(x, y, o26__Wall) && _n < 2; _n += 1)
                            y += 1;
                    }
                }
            }
        }
    }
}

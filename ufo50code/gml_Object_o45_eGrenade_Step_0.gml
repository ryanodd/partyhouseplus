if (y < (camera_get_view_y(view_get_camera(0)) + 16) || place_meeting(x, y - 16, obj_floor))
{
    y += 1;
    
    if (place_meeting(x, y - 32, obj_floor))
        vspeed += 0.05;
    
    if (place_meeting(x, y - 16, obj_floor))
        vspeed += 0.05;
}

if (vspeed > 0 && hspeed != 0)
    rotateTime++;

if (sprite_index == s45_as_eMine)
{
    image_angle = 0;
    image_index = 1 + floor((rotateTime % 10) / 5);
}
else if (rotateTime > 10)
{
    image_angle += (sign(hspeed) * 90);
    rotateTime = 0;
}

if (vspeed < 6)
    vspeed += 0.1;

if (hspeed < 0)
    image_xscale = -1;
else
    image_xscale = 1;

var _splode = false;

if (hitEnemies)
{
    if (place_meeting(x, y, o45__EnemyMoveable))
    {
        var _enemyHit = instance_place(x, y, o45__EnemyMoveable);
        
        if (!(_enemyHit.object_index == o45_eSniperBG && _enemyHit.rise < 30))
            _splode = true;
    }
    
    if (_splode)
    {
        with (o45__EnemyMoveable)
        {
            if (point_distance(x, y, other.x, other.y) < 48)
            {
                hp -= 3;
                
                if (hp > 0)
                {
                    blink = 10;
                    alarm[11] = 1;
                    stunned = true;
                    alarm[9] = 10;
                    hspd = -sign(o45__pAsimov.x - x);
                    vspd = 0;
                    image_index = 0;
                    reloadCount += 10;
                    state = 0;
                }
                else
                {
                    if (worth > 0)
                    {
                        scr45_GainScore(0, worth + 10, x, y);
                        worth = 0;
                    }
                    
                    stunned = true;
                    vspd = -4;
                    
                    if (instance_exists(o45__pAsimov))
                    {
                        if (o45__pAsimov.x < x)
                            hspd = 2;
                        else
                            hspd = -2;
                    }
                }
            }
        }
    }
}

if (_splode)
    instance_destroy();

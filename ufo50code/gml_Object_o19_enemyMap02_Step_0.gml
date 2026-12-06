if (!active)
    exit;

if (t++ >= 300)
{
    t = scrChoose(0, 30, 60, 90);
    
    if (instance_exists(o19_Lizard) && y > (camera_get_view_y(view_get_camera(0)) + 8) && y < ((camera_get_view_y(view_get_camera(0)) + 216) - 8))
    {
        if (!o19_Lizard.misty)
        {
            var dist = point_distance(x, y, o19_Lizard.x, o19_Lizard.y);
            
            if (instance_number(o19_bullet1) < 3 && dist <= 160 && dist >= 32)
            {
                if ((!flip && (y + 8) <= o19_Lizard.y) || (flip && (y - 8) >= o19_Lizard.y))
                {
                    if (instance_exists(o19_Mas) && x > (camera_get_view_x(view_get_camera(0)) + 64) && x < (camera_get_view_x(view_get_camera(0)) + 384) && y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216))
                        scrSfx(o19_Mas.soundMapEnemyShot, 25);
                    
                    var xOff = o19_Lizard.xspeed * 48;
                    var yOff = o19_Lizard.yspeed * 48;
                    var dir = point_direction(x, y, o19_Lizard.x + xOff, o19_Lizard.y + yOff);
                    dir = round(dir / 15) * 15;
                    dir = scrWrap(dir, 360);
                    
                    if (!flip)
                    {
                        if (dir < 90)
                            dir = 360;
                        
                        dir = clamp(dir, 180, 360);
                    }
                    else
                    {
                        dir = clamp(dir, 0, 180);
                    }
                    
                    var bul = instance_create(x + lengthdir_x(4, dir), y + lengthdir_y(4, dir), o19_bullet1);
                    bul.dir = dir;
                }
            }
        }
    }
}

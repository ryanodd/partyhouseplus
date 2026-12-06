if (!active)
    exit;

spd *= 0.96;

if (tAnim != -1)
{
    if (tAnim-- <= 0)
    {
        image_speed = 0.1;
        image_index = floor(image_index);
        tAnim = -1;
    }
}

if (spd < 0.2)
{
    dir = scrWrap(dir + (scrChoose(30, 60, 90, 120) * scrChoose(-1, 1)), 360);
    
    if (!passive && instance_exists(o19_Lizard))
    {
        if (!o19_Lizard.misty)
        {
            dir = point_direction(x, y, o19_Lizard.x, o19_Lizard.y);
            dir = round(dir / 30) * 30;
            
            if (scrIRandomRange(0, 5) == 0)
                dir += scrChoose(-60, 60);
        }
    }
    
    image_speed = 0.1;
    
    if (scrIRandomRange(0, 6) == 0)
    {
        if (instance_exists(o19_Mas) && x > (camera_get_view_x(view_get_camera(0)) + 64) && x < (camera_get_view_x(view_get_camera(0)) + 384) && y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216))
            scrSfx(o19_Mas.soundMapEnemySwimA[scrIRandomRange(0, 2)], 20);
        
        image_speed = 0.2;
        tAnim = 20;
        spd = 3;
    }
    else
    {
        spd = scrChoose(1, 1.8);
    }
    
    if (lengthdir_x(spd, dir) < 0)
        face = -1;
    else
        face = 1;
}

scrMovX(lengthdir_x(spd, dir));
scrMovY(lengthdir_y(spd, dir));

if (t++ >= 600)
    instance_destroy();

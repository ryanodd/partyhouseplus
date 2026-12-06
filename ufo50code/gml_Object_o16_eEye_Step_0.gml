if (t++ >= 210)
{
    t = scrChoose(0, 30, 60);
    var _xview = camera_get_view_x(view_get_camera(0));
    
    if ((x + 8) > _xview && (x + 8) < (_xview + 384))
    {
        var _yview = camera_get_view_y(view_get_camera(0));
        
        if ((y + 8) > _yview && (y + 8) < (_yview + 216))
        {
            if (instance_exists(oPlayer) && instance_number(o16_Bullet03) < 6)
            {
                if (step++ < 3)
                {
                    var dir = point_direction(x + 8, y + 8, oPlayer.x, oPlayer.y);
                    dir = round(dir / 15) * 15;
                    dir += scrChoose(-30, -15, 0, 15, 30);
                    var bul = instance_create(x + 8, y + 8, o16_Bullet03);
                    bul.direction = dir;
                    bul.speed = 0.5;
                }
                else
                {
                    t = 0;
                    step = 0;
                }
            }
        }
    }
}

if (!active)
    exit;

if (t-- <= 0)
{
    t = scrChoose(60, 180, 240, 300);
    
    if (collision_rectangle(x, y, xmax, ymax, oPlayer, 0, 0) && instance_number(o24_eMonkey) < 4)
    {
        var num = instance_number(o24_eSPoint);
        var count = 0;
        
        for (var i = 0; i < num; i++)
        {
            if (collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, instance_find(o24_eSPoint, i), 0, 0))
            {
                list[count] = instance_find(o24_eSPoint, i);
                count++;
            }
        }
        
        if (count > 0)
        {
            with (list[scrIRandomRange(0, count - 1)])
            {
                var xspawn = scrIRandomRange(x + 16, (x + (image_xscale * 16)) - 16);
                xspawn = floor(xspawn / 16) * 16;
                
                if (instance_exists(oPlayer))
                {
                    var safety = 0;
                    
                    while (abs(xspawn - oPlayer.x) < 24)
                    {
                        xspawn = scrIRandomRange(x + 16, (x + (image_xscale * 16)) - 16);
                        xspawn = floor(xspawn / 16) * 16;
                        
                        if (safety++ >= 10)
                            break;
                    }
                }
                
                var _enemy = instance_create(xspawn, y + 4, o24_eMonkey);
                _enemy.visible = true;
            }
        }
    }
}

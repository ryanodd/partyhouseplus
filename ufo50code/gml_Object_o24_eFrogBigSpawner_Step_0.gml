if (!active)
    exit;

if (t-- <= 0)
{
    t = scrChoose(90, 150, 210);
    
    while (t == tPrev)
        t = scrChoose(90, 180, 300);
    
    tPrev = t;
    var _frogTotal = instance_number(o24_eFrogBig);
    var _frogOnScreen = 0;
    
    for (var i = 0; i < _frogTotal; i++)
    {
        var _frogCheck = instance_find(o24_eFrogBig, i);
        
        if (collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, _frogCheck, 0, 0))
            _frogOnScreen++;
    }
    
    var p = collision_rectangle(x, y, xmax, ymax, o24_Player, 0, 0);
    
    if (verify(p) && _frogOnScreen < 4 && collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, o24_eSPoint, 0, 0))
    {
        var num = 0;
        var stot = instance_number(o24_eSPoint);
        var slist;
        
        for (var i = 0; i < stot; i++)
        {
            var spoint = instance_find(o24_eSPoint, i);
            
            if (collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, spoint, 0, 0))
            {
                slist[num] = spoint;
                num++;
            }
        }
        
        if (num > 0)
        {
            var rrand = scrIRandomRange(0, num - 1);
            var _x = (slist[rrand].x + 8) - 24;
            var _y = (slist[rrand].y + 8) - 24;
            
            if (!collision_rectangle(_x, _y, _x + 48, _y + 32, oPlayer, 0, 0))
            {
                var enemy = instance_create(slist[rrand].x + 8, slist[rrand].y + 8, o24_eFrogBig);
                
                with (enemy)
                {
                    activeState = STATE_ACTIVE;
                    dangerous = false;
                    face = 1;
                    state = 50;
                    depth = 60;
                    visible = true;
                }
            }
            else
            {
                t = 10;
            }
        }
    }
}

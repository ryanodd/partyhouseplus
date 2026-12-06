if (!global.spawn_teleghost)
    exit;

y = camera_get_view_y(view_get_camera(0));

if (!active)
    exit;

if (t-- <= 0)
{
    t = scrChoose(60, 180, 210, 240);
    var xv = camera_get_view_x(view_get_camera(0));
    var yv = camera_get_view_y(view_get_camera(0));
    var num = 0;
    
    if (collision_rectangle(xv, yv, xv + 384, yv + 216, o38_eeTeleghostSPoint, 0, 0))
    {
        var ccount = instance_number(o38_eeTeleghostSPoint);
        var spoint;
        
        for (var i = 0; i < ccount; i++)
            spoint[i] = instance_find(o38_eeTeleghostSPoint, i);
        
        var list;
        
        for (var i = 0; i < ccount; i++)
        {
            if (collision_rectangle(xv, yv, xv + 384, yv + 216, spoint[i], 0, 0))
            {
                list[num] = spoint[i];
                num++;
            }
        }
        
        if (instance_number(o38_eeTeleghost) < 3)
        {
            var r = scrIRandomRange(0, num - 1);
            
            if (list[r] == sPre)
            {
                sPre = -1;
            }
            else
            {
                instance_create(list[r].x, list[r].y, o38_eeTeleghost);
                sPre = list[r];
            }
        }
    }
}

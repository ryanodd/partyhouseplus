y = camera_get_view_y(view_get_camera(0));

if (!active)
    exit;

if (t-- <= 0)
{
    t = scrChoose(30, 150, 180, 240);
    var xv = camera_get_view_x(view_get_camera(0));
    var yv = camera_get_view_y(view_get_camera(0));
    var num = 0;
    
    if (collision_rectangle(xv, yv, xv + 384, yv + 216, o38_eeJelborSPoint, 0, 0))
    {
        var ccount = instance_number(o38_eeJelborSPoint);
        var spoint;
        
        for (i = 0; i < ccount; i++)
            spoint[i] = instance_find(o38_eeJelborSPoint, i);
        
        var list;
        
        for (i = 0; i < ccount; i++)
        {
            if (collision_rectangle(xv - 16, yv, xv + 384 + 16, yv + 216, spoint[i], 0, 0))
            {
                list[num] = spoint[i];
                num++;
            }
        }
        
        if (instance_number(o38_eeJelbor) < 3)
        {
            var r = scrIRandomRange(0, num - 1);
            
            if (list[r] == sPre)
            {
                sPre = -1;
            }
            else
            {
                var jel;
                
                if (list[r].dir == 90)
                    jel = instance_create(list[r].x + 16, list[r].y - 8, o38_eeJelbor);
                else if (list[r].dir == 270)
                    jel = instance_create(list[r].x + 16, list[r].y + 24, o38_eeJelbor);
                
                jel.dir = list[r].dir;
                sPre = list[r];
            }
        }
    }
}

y = camera_get_view_y(view_get_camera(0));

if (!active)
    exit;

if (t-- <= 0)
{
    t = scrChoose(30, 60, 90);
    var xv = camera_get_view_x(view_get_camera(0));
    var yv = camera_get_view_y(view_get_camera(0));
    var num = 0;
    
    if (collision_rectangle(xv, yv, xv + 384, yv + 216, o38_eeBuggerSPoint, 0, 0))
    {
        var ccount = instance_number(o38_eeBuggerSPoint);
        var spoint;
        
        for (i = 0; i < ccount; i++)
            spoint[i] = instance_find(o38_eeBuggerSPoint, i);
        
        var list;
        
        for (i = 0; i < ccount; i++)
        {
            if (collision_rectangle(xv, yv, xv + 384, yv + 216, spoint[i], 0, 0))
            {
                list[num] = spoint[i];
                num++;
            }
        }
        
        if (instance_number(o38_eeBugger) < 5)
        {
            var r = scrIRandomRange(0, num - 1);
            
            if (list[r] == sPre)
            {
                sPre = -1;
            }
            else
            {
                var xb, yb;
                
                if (list[r].dir == 0)
                {
                    xb = 16;
                    yb = 0;
                }
                else if (list[r].dir == 90)
                {
                    xb = 0;
                    yb = -16;
                }
                else if (list[r].dir == 180)
                {
                    xb = -16;
                    yb = 0;
                }
                else
                {
                    xb = 0;
                    yb = 16;
                }
                
                var bug = instance_create(list[r].x + xb + 8, list[r].y + yb + 8, o38_eeBugger);
                
                if (scrIRandomRange(0, 1) == 0)
                {
                    bug.face = 1;
                    bug.dir = list[r].dir - 90;
                }
                else
                {
                    bug.face = -1;
                    bug.dir = list[r].dir + 90;
                }
                
                sPre = list[r];
            }
        }
    }
}

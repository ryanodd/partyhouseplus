event_inherited();

if (t-- <= 0)
{
    t = scrChoose(30, 60, 90);
    xAim = scrIRandomRange(-32, 32);
    yAim = scrIRandomRange(-32, 32);
    
    if (scrIRandomRange(0, 2) == 0 && instance_number(o34_eSpore) < 6)
    {
        var p = scr34_playerfind(x, y);
        
        if (p != -1)
        {
            var pdir = point_direction(x, y, p.x, p.y);
            pdir = round(pdir / 15) * 15;
            
            for (var i = -1; i < 2; i++)
            {
                var spore = instance_create(x, y, o34_eSpore);
                spore.direction = pdir + (20 * i);
                spore.speed = 2.5;
            }
        }
    }
}

if (x < (xBase + xAim))
    xsp += acc;
else
    xsp -= acc;

xsp = clamp(xsp, -0.7, 0.7);

if (y < (yBase + yAim))
    ysp += acc;
else
    ysp -= acc;

ysp = clamp(ysp, -0.7, 0.7);
scrMovX(xsp);
scrMovY(ysp);

if (y < (camera_get_view_y(view_get_camera(0)) + 8))
{
    yy = camera_get_view_y(view_get_camera(0)) + 8;
    y = yy;
}

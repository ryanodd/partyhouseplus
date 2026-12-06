depth = -((y + 16) - camera_get_view_y(view_get_camera(0)));

if (state == 0)
{
    t = ++t % 6;
    
    if (t == 0)
    {
        if (!scr31_OnScreen(-16))
            exit;
        
        var p = scr31_pFind(x, y, 1);
        
        if (p != -1)
        {
            var adir = 202.5 + (22.5 * dir);
            var pdir = point_direction(x, y, p.x, p.y - 8);
            
            if (pdir <= 90)
                pdir = 337.5;
            
            pdir = clamp(pdir, 202.5, 337.5);
            
            if (pdir > (adir + 12))
                dir++;
            else if (pdir < (adir - 12))
                dir--;
            
            dir = clamp(dir, 0, 6);
            
            if (dir <= 3)
            {
                face = 1;
                image_index = 3 - dir;
            }
            else
            {
                face = -1;
                image_index = dir - 3;
            }
        }
        
        step = ++step % 16;
        
        if (step == 0)
            state = 1;
    }
}
else if (state == 1)
{
    t = ++t % 30;
    
    if (t == 0)
    {
        with (o31_Mas)
            scrSfx(soundSeekerShoot, 60, false, false);
        
        var _dir = 202.5 + (dir * 22.5);
        var xs = x + lengthdir_x(16, _dir);
        var ys = y + 16 + lengthdir_y(16, _dir);
        var b = instance_create(xs, ys, o31_eFirewallspread);
        b.direction = _dir;
        b.speed = 4;
        state = 2;
    }
}
else if (state == 2)
{
    t = ++t % 30;
    
    if (t == 0)
        state = 0;
}

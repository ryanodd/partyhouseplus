if (!active)
    exit;

xx += lengthdir_x(0.75, dir);
yy += lengthdir_y(0.75, dir);
x = floor(xx);
y = floor(yy);
var p = instance_place(x, y, oPlayer);

if (p)
{
    if (p.iFrames == 0 && !p.godMode)
    {
        var bdir = point_direction(x, y, p.x, p.y);
        p.xspeed += lengthdir_x(0.5, bdir);
        p.yspeed += lengthdir_y(0.5, bdir);
        p.iFrames = 60;
        p.dFlash = 15;
        
        with (p)
            scr19_PlayerMapDamage(other.dmg);
        
        instance_destroy();
        exit;
    }
}

if (t++ >= 240)
{
    instance_destroy();
    exit;
}

if (x < (camera_get_view_x(view_get_camera(0)) + 64 || x > (camera_get_view_x(view_get_camera(0)) + 384) || y < camera_get_view_y(view_get_camera(0)) || y > (camera_get_view_y(view_get_camera(0)) + 216)))
{
    instance_destroy();
    exit;
}

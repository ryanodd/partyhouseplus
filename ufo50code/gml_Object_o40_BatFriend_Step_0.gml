if (state == 10)
{
    if (instance_exists(o40_eGhost))
    {
        var g = instance_nearest(x, y, o40_eGhost);
        var dir = point_direction(x, y, g.x, g.y);
        dir = round(dir / 30) * 30;
        xx += lengthdir_x(1, dir);
        yy += lengthdir_y(1, dir);
        xx = clamp(xx, 1288, 1512);
        yy = clamp(yy, 56, 152);
        x = floor(xx);
        y = floor(yy);
    }
    
    var e = instance_place(x, y, o40_eGhost);
    
    if (e)
    {
        scrSfx(sfx_burn00, 65);
        instance_create(e.x, e.y, o40_FxFire);
        
        with (e)
            instance_destroy();
    }
}

if (y >= ((camera_get_view_y(view_get_camera(0)) - 32) + offset))
{
    for (var i = 0; i < 6; i++)
    {
        var xx = (x + 16) - lengthdir_x(24 * i, dir);
        var yy = (y + 16) - lengthdir_y(24 * i, dir);
        var b = instance_create(xx, yy, o31_eBook);
        b.dir = dir;
        b.img2 = i % 4;
    }
    
    instance_destroy();
}

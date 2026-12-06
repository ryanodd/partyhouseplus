depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;

if (hp <= 0)
{
    vspeed += 0.1;
    hspeed = approach(hspeed, -4, 0.1);
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 216))
        instance_destroy();
    
    if (!dying)
    {
        var obj = instance_create(x, y, o45_ExplosionGen);
        obj.owner = id;
        dying = true;
    }
}

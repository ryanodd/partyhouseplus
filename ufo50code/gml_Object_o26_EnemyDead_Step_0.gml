if (x < (camera_get_view_x(view_get_camera(0)) - 16) || y < (camera_get_view_y(view_get_camera(0)) - 16))
    instance_destroy();

if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 16) && vspeed > 0)
    y = camera_get_view_y(view_get_camera(0)) - 16;

if (y < (camera_get_view_y(view_get_camera(0)) - 16) && vspeed < 0)
    y = camera_get_view_y(view_get_camera(0)) + 216 + 16;

if (!on_ground)
{
    if (vspeed < vspeedMax)
        vspeed += 0.1;
    
    hspeed = approach(hspeed, 0, 0.05);
}
else
{
    hspeed = approach(hspeed, 0, 0.2);
    vspeed = 0;
    
    if (!instance_place(x, y + 16, o26_Plat) && !instance_place(x, y + 16, o26__Wall))
        on_ground = false;
}

if (vspeed > 0)
{
    obj = instance_place(x, y + vspeed, o26__Wall);
    
    if (verify(obj))
    {
        y = obj.y - 16;
        
        if (vspeed < 2)
            instance_destroy();
        else
            vspeed = -vspeed * 0.5;
    }
    
    obj = instance_place(x, y + vspeed, obj_jumpthru);
    
    if (obj && y < (obj.y - 8))
    {
        y = obj.y - 16;
        
        if (vspeed < 2)
            instance_destroy();
        else
            vspeed = -vspeed * 0.5;
    }
}

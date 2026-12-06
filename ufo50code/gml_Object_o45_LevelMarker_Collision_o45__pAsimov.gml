if (room == rm45_CyberOwls)
{
    var obj = instance_create(camera_get_view_x(view_get_camera(0)) - 16, (y + 160) - 24, o45_eGrunt);
    obj.state = -1;
    
    with (obj)
    {
        repeat (10)
        {
            if (place_meeting(x, y, obj_floor))
                y -= 16;
            else
                break;
        }
    }
    
    obj = instance_create(camera_get_view_x(view_get_camera(0)) - 32, (y + 160) - 24, o45_eGrunt);
    obj.state = -1;
    
    with (obj)
    {
        repeat (10)
        {
            if (place_meeting(x, y, obj_floor))
                y -= 16;
            else
                break;
        }
    }
}
else
{
    var obj = instance_create(camera_get_view_x(view_get_camera(0)) - 16, (o45__Game.areaY + o45__Game.areaHeight) - 32, o45_eGrunt);
    obj.state = -1;
    
    with (obj)
    {
        repeat (10)
        {
            if (place_meeting(x, y, obj_floor))
                y -= 16;
            else
                break;
        }
    }
    
    obj = instance_create(camera_get_view_x(view_get_camera(0)) - 32, (o45__Game.areaY + o45__Game.areaHeight) - 32, o45_eGrunt);
    obj.state = -1;
    
    with (obj)
    {
        repeat (10)
        {
            if (place_meeting(x, y, obj_floor))
                y -= 16;
            else
                break;
        }
    }
}

instance_destroy();

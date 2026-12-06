if (t++ == 60)
{
    var e = instance_create(x, y, enemy);
    
    if (enemy == o16_eSiner)
    {
        with (e)
        {
            spawner = true;
            
            if (x < (camera_get_view_x(view_get_camera(0)) + 192))
                face = 1;
        }
    }
    else if (enemy == o16_eSpiderMove)
    {
        with (e)
        {
            if (x >= (camera_get_view_x(view_get_camera(0)) + 192))
                dir = 180;
        }
    }
    
    instance_destroy();
}

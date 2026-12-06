if (state == 0)
{
    if (place_meeting(x, y, o24_Player))
    {
        with (o24_Mas)
        {
            scrSfx(soundQuakeStart, 81);
            tScreenShake = 10;
        }
        
        state = 1;
    }
}

if (state == 1)
{
    if (t++ >= rate)
    {
        t = 0;
        rate -= 3;
        rate = max(rate, 10);
        
        while (abs(xs - xp) <= 16)
            xs = (round((camera_get_view_x(view_get_camera(0)) + scrIRandomRange(0, 384)) / 16) * 16) + 8;
        
        xp = xs;
        instance_create(xs, camera_get_view_y(view_get_camera(0)) - 16, o24_RockDrop);
        
        if (scrIRandomRange(0, 3) == 0)
        {
            with (o24_Mas)
            {
                scrSfx(soundQuakeShake, 80);
                tScreenShake = 10;
            }
        }
        
        if (step++ >= 30)
        {
            t = 0;
            state = 2;
        }
    }
}
else if (state == 2)
{
    if (t++ >= 30)
    {
        if (num == 0)
        {
            var spawner = instance_create(6528, 2912, o24_eFrogBigSpawner);
            spawner.image_xscale = 24;
            spawner.image_yscale = 12;
            spawner.xmax = 7072;
            var camset = collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, o24_CamSet, 0, 0);
            
            if (verify(camset))
            {
                with (camset)
                    instance_destroy();
            }
            
            with (o24_Mas)
            {
                camMode = 51;
                xCamMin = 6528;
                xCamMax = 6912;
                tCamSnap = -60;
                xCamPrev = camera_get_view_x(view_get_camera(0));
                yCamPrev = camera_get_view_y(view_get_camera(0));
            }
        }
        else if (num == 1)
        {
            var camset = collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, o24_CamSet, 0, 0);
            
            if (verify(camset))
            {
                with (camset)
                    instance_destroy();
            }
            
            with (o24_Mas)
            {
                camMode = 52;
                yCamMin = 2464;
                yCamMax = 2912;
                tCamSnap = -60;
                xCamPrev = camera_get_view_x(view_get_camera(0));
                yCamPrev = camera_get_view_y(view_get_camera(0));
            }
            
            var elevator = instance_create(8192, 2720, o24_mplat);
            elevator.dir = 270;
            elevator.range = 20;
        }
        
        instance_destroy();
    }
}
else if (state == 10)
{
}

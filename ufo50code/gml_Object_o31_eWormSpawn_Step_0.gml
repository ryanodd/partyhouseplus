if (state == 0)
{
    if (camera_get_view_y(view_get_camera(0)) == 1344)
    {
        if (t++ == 30)
        {
            t = 0;
            var xc = camera_get_view_x(view_get_camera(0)) + 192;
            var yc = camera_get_view_y(view_get_camera(0)) + 108;
            
            for (var i = 0; i < 4; i++)
            {
                xx[i] = xc + lengthdir_x(192, i * 90);
                yy[i] = yc + lengthdir_y(192, i * 90);
            }
            
            n = scrIRandom(3);
            state = 10;
        }
    }
}
else if (state == 10)
{
    t++;
    
    if ((t % 40) == 0)
    {
        var tt = floor(t / 40);
        
        switch (step)
        {
            case 0:
                if (tt == 1)
                {
                    var p = scr31_pFind(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108, 1);
                    
                    if (p != -1)
                    {
                        n = point_direction(p.x, p.y, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
                        n = round(n / 90);
                        n = scrWrap(n, 4);
                    }
                    
                    var w = instance_create(xx[n], yy[n], o31_eWorm);
                    w.dir = scrWrap((n * 90) + 180, 360);
                    w.pdir = w.dir;
                }
                
                break;
            
            case 1:
                if (tt == 1)
                {
                    var w = instance_create(xx[n], yy[n], o31_eWorm);
                    w.dir = scrWrap((n * 90) + 180, 360);
                    w.pdir = w.dir;
                }
                else if (tt == 3)
                {
                    n += 2;
                    
                    if (n > 3)
                        n -= 4;
                    
                    var w = instance_create(xx[n], yy[n], o31_eWorm);
                    w.dir = scrWrap((n * 90) + 180, 360);
                    w.pdir = w.dir;
                }
                
                break;
            
            case 2:
                if (tt == 1)
                {
                    var w = instance_create(xx[n], yy[n], o31_eWorm);
                    w.dir = scrWrap((n * 90) + 180, 360);
                    w.pdir = w.dir;
                }
                else if (tt == 2)
                {
                    n += 2;
                    
                    if (n > 3)
                        n -= 4;
                    
                    var w = instance_create(xx[n], yy[n], o31_eWorm);
                    w.dir = scrWrap((n * 90) + 180, 360);
                    w.pdir = w.dir;
                }
                
                break;
            
            case 3:
                if (tt == 1)
                {
                    var w = instance_create(xx[n], yy[n], o31_eWorm);
                    w.dir = scrWrap((n * 90) + 180, 360);
                    w.pdir = w.dir;
                }
                else if (tt == 3)
                {
                    n++;
                    
                    if (n > 3)
                        n -= 4;
                    
                    var w = instance_create(xx[n], yy[n], o31_eWorm);
                    w.dir = scrWrap((n * 90) + 180, 360);
                    w.pdir = w.dir;
                }
                else if (tt == 5)
                {
                    n++;
                    
                    if (n > 3)
                        n -= 4;
                    
                    var w = instance_create(xx[n], yy[n], o31_eWorm);
                    w.dir = scrWrap((n * 90) + 180, 360);
                    w.pdir = w.dir;
                }
                else if (tt == 7)
                {
                    n++;
                    
                    if (n > 3)
                        n -= 4;
                    
                    var w = instance_create(xx[n], yy[n], o31_eWorm);
                    w.dir = scrWrap((n * 90) + 180, 360);
                    w.pdir = w.dir;
                }
                
                break;
        }
    }
    
    if (t >= 320)
    {
        t = 0;
        state++;
    }
}
else if (state == 11)
{
    if (instance_number(o31_eWorm) == 0)
    {
        step++;
        
        if (step < 4)
        {
            n = scrIRandom(3);
            state = 10;
        }
        else if (t++ >= 60)
        {
            with (o31_Mas)
            {
                cameraMode = UnknownEnum.Value_2;
                cameraModePrevious = cameraMode;
            }
            
            instance_destroy();
        }
    }
}

enum UnknownEnum
{
    Value_2 = 2
}

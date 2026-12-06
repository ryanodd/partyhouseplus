if (state == 0)
{
    var _static = false;
    
    with (o31_Mas)
    {
        if (cameraMode == UnknownEnum.Value_0)
            _static = true;
    }
    
    if (_static && camera_get_view_x(view_get_camera(0)) == xv && camera_get_view_y(view_get_camera(0)) == yv)
        state++;
}
else if (state == 1)
{
    if (t++ == 20)
    {
        t = 0;
        step++;
        
        switch (step)
        {
            case 1:
                var e = instance_create(xv - 32, yv + 80, o31_eHove1);
                e.dir = 0;
                e.spd = 1;
                e.high = true;
                break;
            
            case 6:
                var e = instance_create(xv + 368, yv + 112, o31_eHove1);
                e.dir = 180;
                e.spd = 1;
                e.high = true;
                break;
            
            case 8:
                var e = instance_create(xv - 32, yv + 96, o31_eHove1);
                e.dir = 0;
                e.spd = 1;
                e.high = true;
                break;
            
            case 10:
                var e = instance_create(xv + 144 + 8, yv - 32, o31_eGnomeG);
                e = instance_create(xv + 192 + 8, yv - 32, o31_eGnomeG);
                break;
            
            case 13:
                var e = instance_create(xv + 368, yv + 128, o31_eHove1);
                e.dir = 180;
                e.spd = 1;
                e.high = true;
                break;
            
            case 18:
                var e = instance_create(xv - 96, yv + 96, o31_eHove2);
                e.dir = 0;
                e.spd = 0.4;
                e.high = true;
                e = instance_create(xv + 384 + 80, yv + 128, o31_eHove2);
                e.dir = 180;
                e.spd = 0.4;
                e.high = true;
                break;
            
            case 19:
                var e = instance_create(xv + 176 + 8, yv + 224, o31_eGnomeG);
                e = instance_create(xv + 224 + 8, yv + 224, o31_eGnomeG);
                break;
            
            case 26:
                var e = instance_create(xv + 176 + 8, yv - 32, o31_eGnomeG);
                e = instance_create(xv + 224 + 8, yv - 32, o31_eGnomeG);
                break;
            
            case 36:
                var e = instance_create(xv + 144 + 8, yv + 224, o31_eGnomeG);
                e = instance_create(xv + 192 + 8, yv + 224, o31_eGnomeG);
                break;
            
            case 40:
                var e = instance_create(xv + 176 + 8, yv - 32, o31_eGnomeG);
                e = instance_create(xv + 224 + 8, yv - 32, o31_eGnomeG);
                break;
            
            case 56:
                state++;
                break;
        }
    }
}
else if (state == 2)
{
    with (o31_Mas)
    {
        cameraMode = UnknownEnum.Value_1;
        cameraModePrevious = cameraMode;
    }
    
    instance_destroy();
}

enum UnknownEnum
{
    Value_0,
    Value_1
}

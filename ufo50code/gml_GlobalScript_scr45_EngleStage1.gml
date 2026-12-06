function scr45_EngleStage1()
{
    switch (timer / 120)
    {
        case 1:
            obj = instance_create(camera_get_view_x(view_get_camera(0)) - 288, areaY + 160, o45_eRunner);
            obj.state = 1;
            break;
        
        case 2:
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 288, areaY + 160, o45_eRunner);
            obj.state = 2;
            break;
        
        case 4:
            obj = instance_create(areaX + 288, areaY + 80, o45_eWindow);
            obj = instance_create(areaX + 288 + 32, areaY + 80, o45_eWindow);
            break;
        
        case 6:
            for (var i = 0; i < 3; i++)
            {
                obj = instance_create(camera_get_view_x(view_get_camera(0)) - 64 - (64 * i), areaY + 160, o45_eRunner);
                obj.state = 1;
            }
            
            break;
        
        case 7:
            obj = instance_create(areaX + 112, areaY + 16, o45_eWindow);
            break;
        
        case 8:
            obj = instance_create(areaX - 32, areaY + 160, o45_eRunner);
            obj.state = 1;
            break;
        
        case 9:
            obj = instance_create(areaX + 288 + 96, areaY + 80, o45_eWindow);
            obj = instance_create(areaX + 288 + 128, areaY + 80, o45_eWindow);
            break;
        
        case 10:
            obj = instance_create(areaX + 272, areaY + 16, o45_eWNader);
            obj = instance_create(areaX - 32, areaY + 160, o45_eCommando);
            obj.state = 1;
            break;
        
        case 11:
            for (var i = 0; i < 6; i++)
            {
                obj = instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 64 + (64 * i), areaY + 160, o45_eRunner);
                obj.state = 2;
            }
            
            break;
        
        case 12:
            obj = instance_create(areaX + 112, areaY + 16, o45_eWindow);
            break;
        
        case 13:
            obj = instance_create(areaX + 272, areaY + 16, o45_eWNader);
            
            if (collision_point(2120, 792, o45_eOilDrum, false, false))
                obj = instance_create(areaX + 192, areaY + 80, o45_eWindow);
            
            break;
        
        case 13.5:
            obj = instance_create(areaX + 272 + 16, areaY + 16, o45_eWNader);
            break;
        
        case 14:
            obj = instance_create(areaX + 272 + 32, areaY + 16, o45_eWNader);
            break;
        
        case 15:
            obj = instance_create(camera_get_view_x(view_get_camera(0)) - 288, areaY + 160, o45_eRunner);
            obj.state = 1;
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 288, areaY + 160, o45_eRunner);
            obj.state = 2;
            break;
        
        case 15.5:
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 288, areaY + 160, o45_eRunner);
            obj.state = 2;
            obj = instance_create(areaX + 112, areaY + 16, o45_eWindow);
            break;
        
        case 16:
            obj = instance_create(areaX + 272 + 128, areaY + 16, o45_eWNader);
            break;
        
        case 17:
            obj = instance_create(areaX + 288, areaY + 80, o45_eWindow);
            obj = instance_create(areaX + 288 + 32, areaY + 80, o45_eWindow);
            obj = instance_create(areaX + 288 + 64, areaY + 80, o45_eWindow);
            obj = instance_create(areaX + 288 + 96, areaY + 80, o45_eWindow);
            obj = instance_create(areaX + 288 + 128, areaY + 80, o45_eWindow);
            break;
        
        case 18:
            obj = instance_create(areaX + areaWidth + 32, areaY + 160, o45_eCommando);
            obj.state = 2;
            break;
        
        case 19:
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 288, areaY + 160, o45_eRunner);
            obj.state = 2;
            break;
        
        case 20:
            obj = instance_create(areaX - 32, areaY + 160, o45_eRunner);
            obj.state = 1;
            break;
        
        case 21:
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 288, areaY + 160, o45_eRunner);
            obj.state = 2;
            break;
        
        case 22:
            obj = instance_create(areaX - 32, areaY + 160, o45_eRunner);
            obj.state = 1;
            break;
        
        case 26:
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 32, areaY + 164, o45_eManiyak);
            obj.state = -1;
            break;
    }
}

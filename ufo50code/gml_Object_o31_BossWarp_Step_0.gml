if (state == 0)
{
    if (boss == o31_eTank)
    {
        if (camera_get_view_y(view_get_camera(0)) == 1344)
        {
            x = 1312;
            y = 1360;
            sprite_index = s31_eTank;
            state = 1;
            exit;
        }
    }
    
    if (boss == o31_eSlorp)
    {
        if (camera_get_view_y(view_get_camera(0)) == 0)
        {
            bossBGM = true;
            x = 960;
            y = 80;
            sprite_index = s31_eSlorpBody;
            state = 1;
            exit;
        }
    }
    
    if (boss == o31_eWozart)
    {
        if (camera_get_view_x(view_get_camera(0)) == 1536 && camera_get_view_y(view_get_camera(0)) == 224)
        {
            bossBGM = true;
            x = 1728;
            y = 272;
            sprite_index = s31_eWozart;
            state = 1;
            exit;
        }
    }
    
    if (boss == o31_eElfazarHum)
    {
        if (camera_get_view_y(view_get_camera(0)) == 0)
        {
            bossBGM = true;
            x = 2112;
            y = 64;
            sprite_index = s31_eElfazarHum;
            state = 1;
            exit;
        }
    }
}
else if (state == 1)
{
    var _inPosition = false;
    
    with (o31_Mas)
    {
        if (cameraMode == UnknownEnum.Value_0)
            _inPosition = true;
    }
    
    if (_inPosition)
    {
        if (t++ >= 30)
        {
            if (bossBGM)
                muteBGM();
            
            with (o31_Mas)
                scrSfx(soundBossWarpIn, 70);
            
            t = 0;
            state = 2;
        }
    }
}
else if (state == 2)
{
    if (t++ >= 60)
    {
        if (bossBGM)
            scrBGM(bgm31_boss);
        
        instance_create(x, y, boss);
        instance_destroy();
    }
}

enum UnknownEnum
{
    Value_0
}

function scr16_pDamage()
{
    if (global.attractMode)
    {
        scrExitToTitleScreen();
        exit;
    }
    
    if (!instance_exists(o16_Mas))
        return 0;
    
    if (!instance_exists(o16_TankMove))
        return 0;
    
    if (!instance_exists(o16_Tank))
        return 0;
    
    if (o16_TankMove.die == -1)
        return 0;
    
    muteBGM();
    
    with (o16_Mas)
        scrSfx(soundTankDie, 80);
    
    instance_create(o16_Tank.x, o16_Tank.y, o16_FxExplosionTank);
    
    with (o16_TankMove)
        instance_destroy();
    
    with (o16_Tank)
        instance_destroy();
    
    with (o16_Switch)
        state = 99;
    
    with (o16_SwitchDoor)
        state = 99;
    
    with (o16_Mas)
    {
        respawn = true;
        tRespawn = 120;
        tChainBlock = -1;
    }
    
    if (room != rm16_Warptank)
        return 0;
    
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    global.g16_camera_mode = UnknownEnum.Value_0;
    
    if (_xview == 1536 && _yview == 0)
    {
        global.g16_xHub = 1472;
        global.g16_yHub = 112;
        global.g16_xCam = 1152;
        global.g16_xCamMin = 1152;
        global.g16_xCamMax = 1152;
        global.g16_yCam = 0;
        global.g16_yCamMin = 0;
        global.g16_yCamMax = 0;
    }
    else if (_xview == 1152 && _yview == 1344)
    {
        global.g16_xHub = 1584;
        global.g16_yHub = 1488;
        global.g16_xCam = 1536;
        global.g16_xCamMin = 1536;
        global.g16_xCamMax = 1536;
        global.g16_yCam = 1344;
        global.g16_yCamMin = 1344;
        global.g16_yCamMax = 1344;
    }
    else
    {
        global.g16_xHub = 944;
        global.g16_yHub = 1280;
        global.g16_xCam = 768;
        global.g16_xCamMin = 768;
        global.g16_xCamMax = 768;
        global.g16_yCam = 1120;
        global.g16_yCamMin = 1120;
        global.g16_yCamMax = 1120;
    }
}

enum UnknownEnum
{
    Value_0
}

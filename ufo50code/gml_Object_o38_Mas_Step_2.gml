if (false && inspection_mode)
{
    scrGetInput(0);
    var _spd = 6;
    
    if (keyboard_check(vk_shift))
        _spd = 24;
    
    if (holdLeft)
        set_xview(camera_get_view_x(view_get_camera(0)) - _spd);
    else if (holdRight)
        set_xview(camera_get_view_x(view_get_camera(0)) + _spd);
    
    if (holdUp)
        set_yview(camera_get_view_y(view_get_camera(0)) - _spd);
    else if (holdDown)
        set_yview(camera_get_view_y(view_get_camera(0)) + _spd);
}

if (!instance_exists(oPlayer))
    exit;

if (gameMode == MODE_OVERWORLD)
{
    var yShake = 0;
    
    if (screenshake > 0)
        yShake = round(scrIRandomRange(-screenshake, screenshake) * 0.02);
    
    set_view(clamp(oPlayer.x - 192, 0, xCamMax), clamp(oPlayer.y - 112 - 4, 0, yCamMax) + yShake);
    exit;
}

if (gameMode == MODE_CAVE)
{
    var yShake = 0;
    
    if (screenshake > 0)
        yShake = round(scrIRandomRange(-screenshake, screenshake) * 0.1);
    
    set_view(clamp(oPlayer.x - 192, 0, caveWidth[currCave] - 384), -((currCave + 1) * 1000) + yShake);
    exit;
}

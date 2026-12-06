if (vspd < 0 && (other.loopCount < other.loopMax || instance_exists(o07__Enemy)))
{
    y += o07__Game.screenHeightEx;
    yLand += o07__Game.screenHeightEx;
    set_yview(camera_get_view_y(view_get_camera(0)) + o07__Game.screenHeightEx);
    
    with (o07__Enemy)
    {
        y += o07__Game.screenHeightEx;
        
        if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 16))
            y = camera_get_view_y(view_get_camera(0)) - 24;
        
        if (place_meeting(x, y, obj_floor) || y > (o07__Game.areaY + o07__Game.areaHeight))
            instance_destroy();
    }
    
    with (o07_pShot)
        y += o07__Game.screenHeightEx;
    
    with (o07_pShadow)
        y += o07__Game.screenHeightEx;
    
    with (o07__EnemyShot)
        y += o07__Game.screenHeightEx;
    
    if (!instance_exists(o07__Enemy))
        other.loopCount++;
}
else if (vspd > 0)
{
    other.loopCount = 0;
}

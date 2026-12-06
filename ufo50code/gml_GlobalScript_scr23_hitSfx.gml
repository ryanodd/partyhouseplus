function scr23_hitSfx(arg0)
{
    var _speed = arg0;
    
    if (inHole)
        exit;
    
    if (abs(_speed) < 1.5)
        exit;
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 152))
        exit;
    
    if (flamingBallTimer != -1)
    {
        with (o23_Mas)
            scrSfx(soundHitFire[scrIRandom(2)], 50);
        
        exit;
    }
    
    if (abs(_speed) < 4)
    {
        with (o23_Mas)
            scrSfx(soundHitWeak[scrIRandom(2)], 20, false, false);
        
        exit;
    }
    
    if (!dunkActive)
    {
        with (o23_Mas)
            scrSfx(soundHitStrong[scrIRandom(2)], 50, false, false);
    }
    else
    {
        with (o23_Mas)
            scrSfx(soundHitStrong[scrIRandom(2)], 50);
    }
}

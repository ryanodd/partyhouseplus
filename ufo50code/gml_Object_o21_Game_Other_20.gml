if (subState == 0)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        subState++;
        stateTimer = 0;
    }
}

if (subState == 1)
{
    subState = 2;
    
    if (shells < CHERRY_TARGET)
    {
        var xview = camera_get_view_x(view_get_camera(0));
        var yview = camera_get_view_y(view_get_camera(0));
        var i = yview + 56;
        
        while (i < (yview + 176))
        {
            var wal = instance_create(xview + 64, i, o21_SleepingWalrus);
            
            with (wal)
            {
                if (i == (yview + 56))
                    sprite_index = s21_Waldorf;
                
                depth = -1;
                state = STATE_SWIMMING;
            }
            
            wal = instance_create(xview + 320, i, o21_SleepingWalrus);
            
            with (wal)
            {
                depth = -1;
                faceDirection = -1;
                state = STATE_SWIMMING;
            }
            
            i += 48;
        }
    }
    
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 2;
        scrollX = 192;
        scrollLines = 30;
        scrollCentered = true;
        scrollSpeed = 0.15;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_21_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 3);
        }
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer == 500)
        bgTileSet = 2;
    
    if (stateTimer == 1000)
        bgTileSet = 3;
    
    if (stateTimer == 1500)
        bgTileSet = 4;
    
    if (!ver(oDCut))
    {
        subState = 3;
        instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 104, o21_TheEnd);
    }
}

if (subState == 3)
{
    if (fire2pressed)
        scrExitToTitleScreen();
}

scrGetInput(0);

if (!ready)
{
    if (pressUp)
    {
        if (sel > 2)
            sel -= 3;
    }
    else if (pressDown)
    {
        if (sel < 3)
            sel += 3;
    }
    else if (pressLeft)
    {
        if (sel != 0 && sel != 3)
            sel--;
    }
    else if (pressRight)
    {
        if (sel != 2 && sel != 5)
            sel++;
    }
    
    if (o22_CharselLeft.val != sel)
        scrSfx(sfx_navi06, 50);
    
    o22_CharselLeft.val = sel;
    o22_PortraitLeft.val = sel;
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    
    switch (sel)
    {
        case 0:
            x = _xv + 112 + 16;
            y = _yv + 64 + 16;
            break;
        
        case 1:
            x = _xv + 112 + 16 + 48;
            y = _yv + 64 + 16;
            break;
        
        case 2:
            x = _xv + 112 + 16 + 96;
            y = _yv + 64 + 16;
            break;
        
        case 3:
            x = _xv + 112 + 16;
            y = _yv + 112 + 16;
            break;
        
        case 4:
            x = _xv + 112 + 16 + 48;
            y = _yv + 112 + 16;
            break;
        
        case 5:
            x = _xv + 112 + 16 + 96;
            y = _yv + 112 + 16;
            break;
    }
    
    if (readyCount > 0)
    {
        readyCount -= 1;
    }
    else if (fire2pressed)
    {
        scrSfx(sfx_select09, 55);
        ready = true;
        o22_Game.p1_sel = sel;
    }
}
else
{
    if (aiDly != -1)
    {
        if (aiDly > 0)
        {
            aiDly--;
        }
        else
        {
            aiDly = -1;
            
            with (o22_HandRight)
            {
                active = true;
                visible = true;
            }
            
            with (o22_CharselRight)
                visible = true;
            
            with (o22_PortraitRight)
                visible = true;
        }
    }
    
    if (o22_Game.numPlayers == 2)
    {
        var _canBackOut = true;
        
        with (o22_HandRight)
        {
            if (ready)
                _canBackOut = false;
        }
        
        if (_canBackOut && fire1pressed)
        {
            ready = false;
            readyCount = readyCountMax;
            o22_Game.p1_sel = -1;
        }
    }
}

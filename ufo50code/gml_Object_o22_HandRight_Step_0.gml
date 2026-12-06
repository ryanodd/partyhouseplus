if (!active)
    exit;

if (!ai)
{
    scrGetInput(1);
    
    if (readyCount > 10)
        readyCount = 10;
}
else
{
    scrInputClear();
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = moveCountMax;
        
        if (sel == 0)
        {
            n = rand(1, 2);
            
            if (n == 1)
                pressDown = true;
            else if (n == 2)
                pressRight = true;
        }
        else if (sel == 1)
        {
            n = rand(1, 3);
            
            if (n == 1)
                pressDown = true;
            else if (n == 2)
                pressLeft = true;
            else if (n == 3)
                pressRight = true;
        }
        else if (sel == 2)
        {
            n = rand(1, 2);
            
            if (n == 1)
                pressDown = true;
            else if (n == 2)
                pressLeft = true;
        }
        else if (sel == 3)
        {
            n = rand(1, 2);
            
            if (n == 1)
                pressUp = true;
            else if (n == 2)
                pressRight = true;
        }
        else if (sel == 4)
        {
            n = rand(1, 3);
            
            if (n == 1)
                pressUp = true;
            else if (n == 2)
                pressLeft = true;
            else if (n == 3)
                pressRight = true;
        }
        else if (sel == 5)
        {
            n = rand(1, 2);
            
            if (n == 1)
                pressUp = true;
            else if (n == 2)
                pressLeft = true;
        }
    }
}

if (!ready)
{
    var pSel = sel;
    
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
    
    if (sel != pSel)
        scrSfx(sfx_navi06, 50);
    
    o22_CharselRight.val = sel;
    o22_PortraitRight.val = sel;
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    
    switch (sel)
    {
        case 0:
            x = _xv + 112 + 32;
            y = _yv + 16 + 64 + 16;
            break;
        
        case 1:
            x = _xv + 112 + 32 + 48;
            y = _yv + 16 + 64 + 16;
            break;
        
        case 2:
            x = _xv + 112 + 32 + 96;
            y = _yv + 16 + 64 + 16;
            break;
        
        case 3:
            x = _xv + 112 + 32;
            y = _yv + 16 + 112 + 16;
            break;
        
        case 4:
            x = _xv + 112 + 32 + 48;
            y = _yv + 16 + 112 + 16;
            break;
        
        case 5:
            x = _xv + 112 + 32 + 96;
            y = _yv + 16 + 112 + 16;
            break;
    }
    
    if (ai)
    {
        if (readyCount > 0)
            readyCount -= 1;
        else if (o22_Game.charsDefeated[sel] == 0 && sel != o22_Game.p1_sel)
            event_user(0);
    }
    else if (readyCount > 0)
    {
        readyCount -= 1;
    }
    else if (fire2pressed)
    {
        event_user(0);
    }
}
else if (!ai)
{
    var _canBackOut = true;
    
    with (o22_HandLeft)
    {
        if (ready)
            _canBackOut = false;
    }
    
    if (_canBackOut && fire1pressed)
    {
        ready = false;
        readyCount = readyCountMax;
        o22_Game.p2_sel = -1;
    }
}

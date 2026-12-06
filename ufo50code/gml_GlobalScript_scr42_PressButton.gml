function scr42_PressButton(arg0, arg1)
{
    var _button = arg0;
    
    if (GRAVITY < 0 && GRAVITY_CONTROL_FLIP && _button == UP)
        _button = DOWN;
    else if (GRAVITY < 0 && GRAVITY_CONTROL_FLIP && _button == DOWN)
        _button = UP;
    
    if (_button == F1)
    {
        if (arg1 > 0)
        {
            fire1pressed = true;
            fire1Timer = arg1;
        }
        else
        {
            fire1pressed = false;
            fire1 = false;
            fire1Timer = 0;
        }
    }
    else if (_button == F2)
    {
        if (arg1 > 0)
        {
            fire2pressed = true;
            fire2Timer = arg1;
        }
        else
        {
            fire2pressed = false;
            fire2 = false;
            fire2Timer = 0;
        }
    }
    else if (_button == UP)
    {
        if (arg1 > 0)
        {
            pressUp = true;
            upTimer = arg1;
        }
        else
        {
            pressUp = false;
            holdUp = false;
            upTimer = 0;
        }
    }
    else if (_button == DOWN)
    {
        if (arg1 > 0)
        {
            pressDown = true;
            downTimer = arg1;
        }
        else
        {
            pressDown = false;
            holdDown = false;
            downTimer = 0;
        }
    }
}

function scrPlaybackInputs()
{
    if (global.newInputFrame)
    {
        global.newInputFrame = false;
        var i = 0;
        
        while (i < array_length(global.inputPlayback) && global.inputPlayback[i][0] != global.inputFrame)
            i++;
        
        while (i < array_length(global.inputPlayback) && global.inputPlayback[i][0] == global.inputFrame)
        {
            var _button = global.inputPlayback[i][1];
            var _type = global.inputPlayback[i][2];
            var _value = global.inputPlayback[i][3];
            
            if (_button == 0)
            {
                if (_type == 0)
                    global.amPressUp = _value;
                
                if (_type == 1)
                    global.amHoldUp = _value;
            }
            
            if (_button == 1)
            {
                if (_type == 0)
                    global.amPressDown = _value;
                
                if (_type == 1)
                    global.amHoldDown = _value;
            }
            
            if (_button == 2)
            {
                if (_type == 0)
                    global.amPressLeft = _value;
                
                if (_type == 1)
                    global.amHoldLeft = _value;
            }
            
            if (_button == 3)
            {
                if (_type == 0)
                    global.amPressRight = _value;
                
                if (_type == 1)
                    global.amHoldRight = _value;
            }
            
            if (_button == 4)
            {
                if (_type == 0)
                    global.amFire1pressed = _value;
                
                if (_type == 1)
                    global.amFire1 = _value;
                
                if (_type == 2)
                    global.amFire1released = _value;
            }
            
            if (_button == 5)
            {
                if (_type == 0)
                    global.amFire2pressed = _value;
                
                if (_type == 1)
                    global.amFire2 = _value;
                
                if (_type == 2)
                    global.amFire2released = _value;
            }
            
            if (_button == 6)
            {
                global.playbackOver = true;
                return true;
            }
            
            i++;
        }
        
        global.inputFrame++;
    }
    
    pressUp = global.amPressUp;
    holdUp = global.amHoldUp;
    pressDown = global.amPressDown;
    holdDown = global.amHoldDown;
    pressLeft = global.amPressLeft;
    holdLeft = global.amHoldLeft;
    pressRight = global.amPressRight;
    holdRight = global.amHoldRight;
    fire1pressed = global.amFire1pressed;
    fire1 = global.amFire1;
    fire1released = global.amFire1released;
    fire2pressed = global.amFire2pressed;
    fire2 = global.amFire2;
    fire2released = global.amFire2released;
    return true;
}

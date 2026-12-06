var _yBelow = y + 1;
var _safety = 0;
var _edgeRoll = false;

if ((direction % 180) == 0)
{
    if (brakeDly == 0)
    {
        var _fric = 0.95;
        
        if (!place_meeting(x, _yBelow, o23_BD1) && !place_meeting(x, _yBelow, o23_BD2))
        {
            if (place_meeting(x, _yBelow, o23_Sand))
                _fric = 0.7;
            else if (place_meeting(x, _yBelow, o23_IceBlock))
                _fric = 0.985;
        }
        
        scr23_calc(SET_SPEED, sp * _fric);
    }
    
    var _xAhead;
    
    if (xsp < 0)
        _xAhead = ceil(xx + xsp);
    else
        _xAhead = floor(xx + xsp);
    
    if (place_meeting(_xAhead, y, o23_B))
    {
        var _xspSign = sign(xsp);
        
        while (!place_meeting(x + _xspSign, y, oBlockPar))
        {
            x += _xspSign;
            
            if (_safety++ >= 8)
                break;
        }
        
        xx = x;
        scr23_calc(SET_XSPEED, -(xsp * 0.8));
        allowFreeMovement = false;
    }
    else if (place_meeting(_xAhead, y, o23_BD1))
    {
        while (!place_meeting(x + 1, y, oBlockPar))
        {
            x++;
            
            if (_safety++ >= 8)
                break;
        }
        
        xx = x;
        scr23_calc(SET_DIRECTION, 45);
    }
    else if (place_meeting(_xAhead, y, o23_BD2))
    {
        while (!place_meeting(x - 1, y, oBlockPar))
        {
            x--;
            
            if (_safety++ >= 8)
                break;
        }
        
        xx = x;
        scr23_calc(SET_DIRECTION, 135);
    }
    
    if (!place_meeting(x - 4, _yBelow, oBlockPar))
    {
        scr23_calc(SET_XSPEED, xsp - 0.02);
        _edgeRoll = true;
    }
    else if (!place_meeting(x + 4, _yBelow, oBlockPar))
    {
        scr23_calc(SET_XSPEED, xsp + 0.02);
        _edgeRoll = true;
    }
    
    if (_edgeRoll && place_meeting(x, _yBelow, o23_pin))
    {
        var _speedSet = 0;
        
        if (xsp < 0)
            _speedSet = min(xsp, -0.2);
        else
            _speedSet = max(xsp, 0.2);
        
        scr23_calc(SET_XSPEED, _speedSet);
    }
}
else
{
    if (place_meeting(x, _yBelow, o23_BD1))
    {
        scr23_calc(SET_XSPEED, xsp - 0.075);
        scr23_calc(SET_YSPEED, ysp + 0.075);
    }
    else if (place_meeting(x, _yBelow, o23_BD2))
    {
        scr23_calc(SET_XSPEED, xsp + 0.075);
        scr23_calc(SET_YSPEED, ysp + 0.075);
    }
    
    var _xAhead;
    
    if (xsp < 0)
        _xAhead = ceil(xx + xsp);
    else
        _xAhead = floor(xx + xsp);
    
    var _yAhead;
    
    if (ysp < 0)
        _yAhead = ceil(yy + ysp);
    else
        _yAhead = floor(yy + ysp);
    
    var block90 = instance_place(_xAhead, _yAhead, o23_B);
    
    if (verify(block90))
    {
        if (block90.y > y)
        {
            xx += xsp;
            
            if (xsp < 0)
                x = ceil(xx);
            else
                x = floor(xx);
            
            y = block90.y - 4;
            yy = y;
            
            if (xsp < 0)
                scr23_calc(SET_DIRECTION, 180);
            else
                scr23_calc(SET_DIRECTION, 0);
            
            allowFreeMovement = false;
        }
        else
        {
            var _slope = instance_place(x, y + 1, o23_BD1);
            
            if (verify(_slope))
            {
                x = _slope.x + 12;
                y = _slope.y - 2;
                xx = x;
                yy = y;
            }
            
            _slope = instance_place(x, y + 1, o23_BD2);
            
            if (verify(_slope))
            {
                x = _slope.x + 4;
                y = _slope.y - 2;
                xx = x;
                yy = y;
            }
            
            scr23_calc(SET_XSPEED, -(xsp * 0.8));
            allowFreeMovement = false;
            state = STATE_IN_AIR;
        }
    }
}

if (!place_meeting(x, y + 1, oBlockPar))
    state = STATE_IN_AIR;

if (!distEvaluated && !inHole && sp < 0.4 && !_edgeRoll)
{
    distEvaluated = true;
    
    if (closeShot)
    {
        with (o23_Mas)
            scrSfx(soundDmClose, 50, false, false);
        
        scr23_SetDM(DM_CLOSE);
    }
    else if (lastDist < (goalDist - 128))
    {
        scr23_SetDM(DM_WRONG_WAY);
    }
}

if (sp > 0.1)
{
    if (allowFreeMovement)
    {
        xx += xsp;
        yy += ysp;
        
        if (xsp < 0)
            x = ceil(xx);
        else
            x = floor(xx);
        
        if (ysp < 0)
            y = ceil(yy);
        else
            y = floor(yy);
    }
}
else if (place_meeting(x, y + 1, o23_B) && !_edgeRoll)
{
    logX[shotCount] = x;
    logY[shotCount] = y;
    xx = x;
    yy = y;
    
    if (!inHole)
    {
        state = STATE_SHOT_COOLDOWN;
    }
    else if (holeInOneDelay == 0)
    {
        state = STATE_IN_HOLE;
        
        with (o23_Mas)
            event_user(EVENT_TURN_ORDER);
    }
}

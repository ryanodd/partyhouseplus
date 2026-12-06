var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var _xviewPrev = _xview;
var _yviewPrev = _yview;
var _camera_mode = global.g16_camera_mode;

if (instance_exists(oPlayer))
{
    if (_camera_mode == UnknownEnum.Value_1)
    {
        if (scrollDir == 1)
            xv = clamp(oPlayer.x - 192, -32, ((lvSize[global.g16_lvCurr] - 1) * 384) + 16);
        else
            xv = clamp(oPlayer.x - 192, room_width - (lvSize[global.g16_lvCurr] * 384) - 32, room_width - 368);
    }
    
    if (_camera_mode == UnknownEnum.Value_2)
    {
        if (scrollDir == 1)
            yv = clamp(player.y - 112, -16, (lvSize[global.g16_lvCurr] - 1) * 224);
        else
            yv = clamp(player.y - 112, room_height - (lvSize[global.g16_lvCurr] * 224) - 16, room_height - 224);
    }
    
    if (multiScroll)
    {
        switch (_camera_mode)
        {
            case UnknownEnum.Value_0:
                xv = clamp(xv, xCamMin, xCamMax);
                yv = clamp(yv, yCamMin, yCamMax);
                break;
            
            case UnknownEnum.Value_1:
                xv = clamp(xv, xCamMin - 32, xCamMax + 16);
                yv = clamp(yv, yCamMin, yCamMax);
                break;
            
            case UnknownEnum.Value_2:
                xv = clamp(xv, xCamMin, xCamMax);
                yv = clamp(yv, yCamMin - 16, yCamMax);
                break;
        }
    }
    
    var cm = 16;
    
    switch (_camera_mode)
    {
        case UnknownEnum.Value_0:
            if (_xview < xv)
            {
                if ((xv - _xview) < 144)
                    cm = 8;
                
                _xview = _xview + cm;
            }
            else if (_xview > xv)
            {
                if ((_xview - xv) < 144)
                    cm = 8;
                
                _xview = _xview - cm;
            }
            
            if (_yview < yv)
            {
                if ((yv - _yview) < 96)
                    cm = 8;
                
                _yview = _yview + cm;
            }
            else if (_yview > yv)
            {
                if ((_yview - yv) < 96)
                    cm = 8;
                
                _yview = _yview - cm;
            }
            
            break;
        
        case UnknownEnum.Value_1:
            if (_yview < yv)
                _yview += 8;
            else if (_yview > yv)
                _yview -= 8;
            
            if (_xview < (xv - 16))
            {
                if ((xv - 16 - _xview) < 144)
                    cm = 8;
                
                _xview = _xview + cm;
            }
            else if (_xview > (xv + 32))
            {
                if (((_xview - xv) + 32) < 144)
                    cm = 8;
                
                _xview = _xview - cm;
            }
            
            break;
        
        case UnknownEnum.Value_2:
            if (_xview < xv)
                _xview += 8;
            else if (_xview > xv)
                _xview -= 8;
            
            if (_yview < yv)
            {
                if ((yv - _yview) < 96)
                    cm = 8;
                
                _yview = _yview + cm;
            }
            else if (_yview > (yv + 16))
            {
                if (((_yview - yv) + 16) < 96)
                    cm = 8;
                
                _yview = _yview - cm;
            }
            
            break;
    }
}

if (_xview != _xviewPrev)
    set_xview(_xview);

if (_yview != _yviewPrev)
    set_yview(_yview);

if (lobbyTrans)
{
    if ((_camera_mode == UnknownEnum.Value_0 && _xview == xv && _yview == yv) || (_camera_mode == UnknownEnum.Value_1 && _xview == xv) || (_camera_mode == UnknownEnum.Value_2 && _yview == yv))
    {
        event_user(EVENT_BGM_CHANGE);
        lobbyTrans = false;
        
        with (o16_CapsulePad)
            visible = true;
        
        with (o16_AppearBlock)
            visible = true;
        
        with (o16_Npc)
            visible = true;
        
        with (oPlayer)
            active = true;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}

if (state == 1)
    exit;

if (!verify(p1))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var screenShake = 0;

if (tScreenShake > 0)
    screenShake = round(tScreenShake * 0.1) * scrChoose(-1, 1);

switch (camMode)
{
    case 0:
        _yview = yCamMin + screenShake;
        break;
    
    case 1:
        if ((p1.x - _xview) > 192)
            xCamMin = max(xCamMin, p1.x - 192);
        
        _xview = clamp(_xview, xCamMin, xCamMax);
        _yview = yCamMin + screenShake;
        break;
    
    case 10:
        _xview = clamp(p1.x - 192, xCamMin, xCamMax);
        
        if (p1.y < (_yview + 96))
            _yview = p1.y - 96;
        else if (p1.y > (_yview + 128))
            _yview = p1.y - 128;
        
        _yview = clamp(_yview, yCamMin, yCamMax) + screenShake;
        break;
    
    case 50:
        tCamSnap++;
        
        if (tCamSnap >= 0)
        {
            _xview = round(lerp(xCamPrev, xCamMin, tCamSnap / 20));
            _yview = round(lerp(yCamPrev, yCamMin, tCamSnap / 20)) + screenShake;
            
            if (tCamSnap >= 20)
            {
                tCamSnap = 0;
                _xview = xCamMin;
                camMode = 0;
            }
        }
        
        break;
    
    case 51:
        tCamSnap++;
        _yview = yCamMin + screenShake;
        
        if (tCamSnap >= 0)
        {
            _xview = round(lerp(xCamPrev, max(p1.x - 192, xCamMin), tCamSnap / 20));
            
            if (tCamSnap >= 20)
            {
                tCamSnap = 0;
                _xview = p1.x - 192;
                _xview = clamp(_xview, xCamMin, xCamMax);
                camMode = 1;
            }
        }
        
        break;
    
    case 52:
        if (tCamSnap <= 0)
            yCamRef = _yview;
        
        tCamSnap++;
        
        if (tCamSnap >= 0)
        {
            _xview = round(lerp(xCamPrev, p1.x - 192, tCamSnap / 20));
            _xview = clamp(_xview, xCamMin, xCamMax);
            
            if (p1.y < (_yview + 96))
                yCamRef = p1.y - 96;
            else if (p1.y > (_yview + 128))
                yCamRef = p1.y - 128;
            
            yCamRef = clamp(yCamRef, yCamMin, yCamMax);
            _yview = lerp(yCamPrev, yCamRef, tCamSnap / 20);
            
            if (tCamSnap >= 20)
            {
                tCamSnap = 0;
                _xview = clamp(p1.x - 192, xCamMin, xCamMax);
                _yview = clamp(yCamRef, yCamMin, yCamMax);
                camMode = 10;
            }
        }
        
        break;
}

set_view(_xview, _yview);

with (o24_bgMoon)
{
    x = _xview + 96;
    
    if (x >= 3968)
        instance_destroy();
}

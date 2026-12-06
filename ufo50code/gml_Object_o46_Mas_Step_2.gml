var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (camMode > 0)
{
    if (global.halfTime == 0)
    {
        with (oPlayer)
        {
            if (!(place_meeting(x - 1, y, oBlockPar) && holdLeft))
            {
                scrMovX(1);
                photoX = x + 128;
            }
        }
        
        with (o46_Pluron)
        {
            if (state != 1)
            {
                xx++;
                x = ceil(xx);
            }
        }
        
        if (_xv < (room_width - 384))
        {
            _xv++;
            set_xview(_xv);
        }
        else
        {
            _xv = room_width - 384;
            set_xview(_xv);
            camMode = 0;
        }
    }
    
    if (camMode == 2)
    {
        var yCamSet = _yv;
        var yPlayerRef = -9999;
        
        if (verify(p1))
            yShipRef[0] = p1.y;
        
        if (verify(p2))
            yShipRef[1] = p2.y;
        
        if (global.numPlayers == 1)
        {
            yPlayerRef = yShipRef[0];
        }
        else
        {
            var _yRefMean = mean(yShipRef[0], yShipRef[1]);
            
            if (verify(p1) && verify(p2))
            {
                yPlayerRef = round(_yRefMean);
            }
            else
            {
                var _lerpValue = camLerp / camLerpMax;
                
                if (verify(p1))
                {
                    if (camLerp > 0)
                        yPlayerRef = floor(lerp(yShipRef[0], _yRefMean, _lerpValue));
                    else
                        yPlayerRef = yShipRef[0];
                }
                else if (verify(p2))
                {
                    if (camLerp > 0)
                        yPlayerRef = floor(lerp(yShipRef[1], _yRefMean, _lerpValue));
                    else
                        yPlayerRef = yShipRef[1];
                }
            }
        }
        
        if (yPlayerRef != -9999)
        {
            if (yPlayerRef < ((_yv + 108) - yThresh))
                yCamSet = yPlayerRef - (108 - yThresh);
            else if (yPlayerRef > (_yv + 108 + yThresh))
                yCamSet = yPlayerRef - (108 + yThresh);
        }
        
        _yv = clamp(yCamSet, 0, room_height - 224);
        set_yview(_yv);
    }
}

with (oBlockFull)
    x = _xv;

with (o46_eChopper)
{
    if (state == 1)
        x = _xv + xPos;
}

with (o46_eSquid)
{
    if (state == 1)
        x = _xv + xPos;
}

if (camLerp > 0)
    camLerp--;

function scr06_GetSlopeCorner(arg0, arg1)
{
    var _slope = instance_position(arg0, arg1, o06_SlopeCorner);
    
    if (_slope != -4)
    {
        var _slopeReturn;
        _slopeReturn[0] = 0;
        _slopeReturn[1] = 1;
        
        if (_slope.image_yscale > 1)
        {
            if (arg1 < (_slope.y + ((_slope.x - arg0) * sign(lerp(_slope.image_yscale, -_slope.image_yscale, clamp(_slope.image_xscale, 0, 1))))))
                _slopeReturn[0] = 1 * sign(_slope.image_xscale);
            else
                _slopeReturn[1] = 1 * sign(_slope.image_yscale);
        }
        else if (arg1 > (_slope.y + ((_slope.x - arg0) * sign(lerp(_slope.image_yscale, -_slope.image_yscale, clamp(_slope.image_xscale, 0, 1))))))
        {
            _slopeReturn[0] = 1 * sign(_slope.image_xscale);
        }
        else
        {
            _slopeReturn[1] = 1 * sign(_slope.image_yscale);
        }
        
        return _slopeReturn;
    }
    
    return undefined;
}

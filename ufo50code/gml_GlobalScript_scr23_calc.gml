function scr23_calc(arg0, arg1)
{
    var _mode = arg0;
    var _valueSet = arg1;
    
    switch (_mode)
    {
        case SET_DIRECTION:
            direction = scrWrap(round(_valueSet), 360);
            xsp = lengthdir_x(sp, direction);
            ysp = lengthdir_y(sp, direction);
            break;
        
        case SET_SPEED:
            sp = min(_valueSet, SPD_MAX);
            xsp = lengthdir_x(sp, direction);
            ysp = lengthdir_y(sp, direction);
            break;
        
        case SET_XSPEED:
        case SET_YSPEED:
            if (_mode == SET_XSPEED)
                xsp = min(_valueSet, SPD_MAX);
            else
                ysp = min(_valueSet, SPD_MAX);
            
            sp = point_distance(x, y, x + xsp, y + ysp);
            direction = point_direction(x, y, x + xsp, y + ysp);
            direction = scrWrap(round(direction), 360);
            break;
    }
}

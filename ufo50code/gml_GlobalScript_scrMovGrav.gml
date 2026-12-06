function scrMovGrav()
{
    var _ysp = argument0;
    var _RESULT_MOVE_FREE = 0;
    var _RESULT_CONTACT_CEILING = 1;
    var _RESULT_CONTACT_GROUND = 2;
    
    if (_ysp <= 0)
    {
        _yAhead = floor(yy + _ysp);
        
        if (!place_meeting(x, _yAhead, obj_floor))
        {
            yy += _ysp;
            y = ceil(yy);
            return _RESULT_MOVE_FREE;
        }
        
        while (!instance_place(x, y - 1, obj_floor))
            y--;
        
        yy = y;
        return _RESULT_CONTACT_CEILING;
    }
    
    var _yDelta = yy - y;
    var _yAhead = ceil(yy + _ysp);
    var _yAheadOffset = ceil(bbox_bottom + _yDelta + _ysp);
    var _cliff = collision_rectangle(bbox_left, bbox_bottom, bbox_right, _yAheadOffset, oCliff, true, false);
    
    if (!place_meeting(x, _yAhead, obj_floor) && !instance_exists(_cliff))
    {
        yy += _ysp;
        y = floor(yy);
        return _RESULT_MOVE_FREE;
    }
    
    while (!instance_place(x, y + 1, obj_floor) && !collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, oCliff, true, false))
        y++;
    
    yy = y;
    return _RESULT_CONTACT_GROUND;
}

function scrUFOPush(arg0)
{
    var _objCheck = arg0;
    
    if (!place_meeting(x, y, _objCheck))
        exit;
    
    var _objTot = instance_number(_objCheck);
    var _collisionList;
    
    for (var i = 0; i < _objTot; i++)
        _collisionList[i] = instance_find(_objCheck, i);
    
    for (var i = 0; i < _objTot; i++)
    {
        var _currObj = _collisionList[i];
        
        if (place_meeting(x, y, _currObj))
        {
            var _slashDir;
            
            if (dad.y < _currObj.y)
            {
                if (dad.x < _currObj.x)
                    _slashDir = 315;
                else
                    _slashDir = 225;
            }
            else if (dad.x < _currObj.x)
            {
                _slashDir = 45;
            }
            else
            {
                _slashDir = 135;
            }
            
            with (_currObj)
            {
                xSpeedXtra = lengthdir_x(1.75, _slashDir) * other.force;
                ySpeedXtra = lengthdir_y(1.75, _slashDir) * other.force;
                
                if (!human)
                {
                    if (other.human)
                        tHumanHurt = 60;
                    
                    holdLeft = false;
                    holdRight = false;
                    nudge = 20;
                }
            }
            
            if (!hit)
            {
                dad.xSpeed += -face * 0.5;
                hit = true;
            }
        }
    }
}

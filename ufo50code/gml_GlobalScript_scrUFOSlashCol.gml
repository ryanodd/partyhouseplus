function scrUFOSlashCol(arg0)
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
            if (global.currGameID == 3)
            {
                with (_currObj)
                    scrUFOeDamageA(true);
            }
            else if (global.currGameID == 38)
            {
                with (_currObj)
                    scrUFOeDamageB(1, true);
            }
            
            if (!hit)
            {
                dad.xSpeed += -(face * 0.5);
                hit = true;
            }
        }
    }
}

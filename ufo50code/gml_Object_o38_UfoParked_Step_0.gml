if (!place_meeting(x, y + 3, oBlockPar))
{
    var _safety = 0;
    
    while (!place_meeting(x, y + 3, oBlockPar))
    {
        y++;
        
        if (_safety++ >= 64)
            instance_destroy();
    }
}

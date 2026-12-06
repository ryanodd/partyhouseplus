function scr04_CanSee(arg0, arg1, arg2, arg3, arg4)
{
    var lookDir = arg0;
    var myX = arg1;
    var myY = arg2;
    var theirX = arg3;
    var theirY = arg4;
    var _UP = 0;
    var _LEFT = 90;
    var _DOWN = 180;
    var _RIGHT = 270;
    var dX = theirX - myX;
    var dY = theirY - myY;
    
    if (lookDir == _DOWN)
    {
        if (dY > 0 && abs(dX) <= 16)
        {
            if (!collision_line(theirX, myY + 16, theirX, theirY, o04__Wall, false, true))
                return true;
        }
    }
    else if (lookDir == _UP)
    {
        if (dY < 0 && abs(dX) <= 16)
        {
            if (!collision_line(theirX, myY - 16, theirX, theirY, o04__Wall, false, true))
                return true;
        }
    }
    else if (lookDir == _LEFT)
    {
        if (dX < 0 && abs(dY) <= 16)
        {
            if (!collision_line(myX - 16, theirY, theirX, theirY, o04__Wall, false, true))
                return true;
        }
    }
    else if (lookDir == _RIGHT)
    {
        if (dX > 0 && abs(dY) <= 16)
        {
            if (!collision_line(myX + 16, theirY, theirX, theirY, o04__Wall, false, true))
                return true;
        }
    }
    
    return false;
}

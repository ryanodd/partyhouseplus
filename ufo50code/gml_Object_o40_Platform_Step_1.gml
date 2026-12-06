if (state == 1)
{
    var xM = lengthdir_x(1, direction);
    var yM = lengthdir_y(1, direction);
    var _player;
    
    if (direction == 0 || direction == 180)
        _player = collision_rectangle(x + xM, y - 1, x + 31 + xM, y + 15, oPlayer, 0, 1);
    else
        _player = collision_rectangle(x, y - 1, x + 31, y + 16, oPlayer, 0, 1);
    
    x += xM;
    y += yM;
    
    with (_player)
    {
        if (!place_meeting(x + xM, y + yM, oBlockPar))
        {
            x += xM;
            xx += xM;
            y += yM;
            yy += yM;
            
            with (o40_PlayerAtt)
            {
                x += xM;
                y += yM;
            }
        }
    }
    
    var turn = instance_place(x, y, o40_PlatformTurn);
    
    if (verify(turn))
    {
        if (direction == 0 || direction == 180)
        {
            if (x == turn.x)
                direction = scrWrap(direction + 180, 360);
        }
        else if (y == turn.y)
        {
            direction = scrWrap(direction + 180, 360);
        }
    }
}

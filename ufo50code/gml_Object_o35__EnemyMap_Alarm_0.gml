si = 86;
var _west = o35_Game.map[mx - 1][my] != "0";
var _east = o35_Game.map[mx + 1][my] != "0";
var _north = o35_Game.map[mx][my - 1] != "0";
var _south = o35_Game.map[mx][my + 1] != "0";

if (_west)
{
    if (_east)
    {
        if (_north)
            moveDir = 3;
        else
            moveDir = 1;
    }
    else if (_south)
    {
        moveDir = 1;
    }
    else
    {
        moveDir = 0;
    }
}
else if (_south)
{
    if (_north)
    {
        if (_west)
            moveDir = 0;
        else
            moveDir = 2;
    }
    else if (_east)
    {
        moveDir = 2;
    }
    else
    {
        moveDir = 1;
    }
}
else if (_east)
{
    if (_west)
    {
        if (_south)
            moveDir = 1;
        else
            moveDir = 3;
    }
    else if (_north)
    {
        moveDir = 3;
    }
    else
    {
        moveDir = 2;
    }
}
else if (_north)
{
    if (_south)
    {
        if (_east)
            moveDir = 2;
        else
            moveDir = 0;
    }
    else if (_west)
    {
        moveDir = 0;
    }
    else
    {
        moveDir = 3;
    }
}

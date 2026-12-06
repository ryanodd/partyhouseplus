function scr35_MobMove(arg0)
{
    var _moveType = arg0;
    var _mpx = mx;
    var _mpy = my;
    var randMove = false;
    
    switch (_moveType)
    {
        case 2:
            if (mx < o35_Game.pX && (!scr35_TileCheckSolid(o35_Game.map[mx + 1][my]) && o35_Game.map[mx + 1][my] != "5"))
                mx += 1;
            else if (mx > o35_Game.pX && (!scr35_TileCheckSolid(o35_Game.map[mx - 1][my]) && o35_Game.map[mx - 1][my] != "5"))
                mx -= 1;
            else if (my < o35_Game.pY && (!scr35_TileCheckSolid(o35_Game.map[mx][my + 1]) && o35_Game.map[mx][my + 1] != "5"))
                my += 1;
            else if (my > o35_Game.pY && (!scr35_TileCheckSolid(o35_Game.map[mx][my - 1]) && o35_Game.map[mx][my - 1] != "5"))
                my -= 1;
            else
                randMove = true;
            
            break;
        
        case 3:
            if (mx > o35_Game.pX && !scr35_TileCheckSolid(o35_Game.map[mx + 1][my]))
                mx += 1;
            else if (mx < o35_Game.pX && !scr35_TileCheckSolid(o35_Game.map[mx - 1][my]))
                mx -= 1;
            else if (my > o35_Game.pY && !scr35_TileCheckSolid(o35_Game.map[mx][my + 1]))
                my += 1;
            else if (my < o35_Game.pY && !scr35_TileCheckSolid(o35_Game.map[mx][my - 1]))
                my -= 1;
            else
                randMove = true;
            
            break;
        
        case 4:
            if (!scr35_TileCheckSolid(o35_Game.map[mx + lengthdir_x(1, moveDir * 90)][my + lengthdir_y(1, moveDir * 90)]))
            {
                mx += lengthdir_x(1, moveDir * 90);
                my += lengthdir_y(1, moveDir * 90);
            }
            else
            {
                repeat (4)
                {
                    moveDir -= 1;
                    
                    if (!scr35_TileCheckSolid(o35_Game.map[mx + lengthdir_x(1, moveDir * 90)][my + lengthdir_y(1, moveDir * 90)]))
                        break;
                }
            }
            
            break;
        
        default:
            randMove = true;
            break;
    }
    
    if (randMove)
    {
        var n = rand(1, 4);
        
        if (n == 1 && !scr35_TileCheckSolid(o35_Game.map[mx - 1][my]))
            mx -= 1;
        else if (n == 2 && !scr35_TileCheckSolid(o35_Game.map[mx + 1][my]))
            mx += 1;
        else if (n == 3 && !scr35_TileCheckSolid(o35_Game.map[mx][my - 1]))
            my -= 1;
        else if (n == 4 && !scr35_TileCheckSolid(o35_Game.map[mx][my + 1]))
            my += 1;
        else if (!scr35_TileCheckSolid(o35_Game.map[mx - 1][my]))
            mx -= 1;
        else if (!scr35_TileCheckSolid(o35_Game.map[mx + 1][my]))
            mx += 1;
        else if (!scr35_TileCheckSolid(o35_Game.map[mx][my - 1]))
            my -= 1;
        else if (!scr35_TileCheckSolid(o35_Game.map[mx][my + 1]))
            my += 1;
    }
    
    var _inSolid = false;
    
    with (o35__EnemyMap)
    {
        if (id != other.id)
        {
            if (mx == other.mx && my == other.my)
            {
                if (_moveType == 4)
                {
                    mx = _mpx;
                    my = _mpy;
                }
                else
                {
                    other.mx = _mpx;
                    other.my = _mpy;
                }
            }
        }
    }
    
    with (o35__Interactable)
    {
        if (ox == other.mx && oy == other.my && isWall)
            _inSolid = true;
    }
    
    if (_inSolid)
    {
        mx = _mpx;
        my = _mpy;
        moved = false;
    }
}

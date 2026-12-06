alarm[0] = 10;

if (instance_exists(oTextBox))
{
    alarm[0] = 1;
    exit;
}

if (moveDir != -1)
{
    var _opx = ox;
    var _opy = oy;
    ox += lengthdir_x(1, moveDir);
    oy += lengthdir_y(1, moveDir);
    
    if (scr35_TileCheckSolid(o35_Game.map[ox][oy]))
    {
        ox = _opx;
        oy = _opy;
        instance_destroy();
        exit;
    }
    
    with (o35__Interactable)
    {
        if (id != other.id)
        {
            if (ox == _opx && oy == _opy && !isWall && canMove)
            {
                ox = other.ox;
                oy = other.oy;
            }
        }
    }
    
    with (o35__EnemyMap)
    {
        if (mx == _opx && my == _opy)
        {
            mx = other.ox;
            my = other.oy;
            mapStunned = 2;
        }
    }
    
    if ((ox == o35_Game.pX && oy == o35_Game.pY) || hasPlayer)
    {
        hasPlayer = true;
        o35_Game.pX = ox;
        o35_Game.pY = oy;
    }
}

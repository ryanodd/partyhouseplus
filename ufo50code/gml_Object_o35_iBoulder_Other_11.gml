if (rollDir == -1)
{
    duration--;
    shake = 4;
    rollDir = point_direction(o35_Game.oX, o35_Game.oY, ox, oy);
    var _opx = ox;
    var _opy = oy;
    ox += lengthdir_x(1, rollDir);
    oy += lengthdir_y(1, rollDir);
    var _check = o35_Game.map[ox][oy];
    
    if (scr35_TileCheckSolid(_check) && _check != "5")
    {
        ox = _opx;
        oy = _opy;
        rollDir = -1;
    }
    else if (_check == "5")
    {
        o35_Game.map[ox][oy] = "0";
        o35_Background.y += 8;
        instance_destroy();
    }
}
else
{
    shake = 4;
}

o35_Game.moved = true;

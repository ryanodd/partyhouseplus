var _dir = point_direction(o35_Game.oX, o35_Game.oY, ox, oy);
var _opx = ox;
var _opy = oy;
ox += lengthdir_x(1, _dir);
oy += lengthdir_y(1, _dir);
var _check = o35_Game.map[ox][oy];

if (scr35_TileCheckSolid(_check))
{
    ox = _opx;
    oy = _opy;
    duration--;
    shake = 10;
}
else
{
    with (o35__EnemyMap)
    {
        if (mx == other.ox && my == other.oy)
        {
            other.ox = _opx;
            other.oy = _opy;
            isFrozen = 10;
        }
    }
}

o35_Game.moved = true;

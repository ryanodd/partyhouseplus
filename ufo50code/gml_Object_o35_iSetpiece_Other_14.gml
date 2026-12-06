var _id = id;
var __id = exitFrom;
var _dir = exitAngle;

with (o35_Game)
{
    __id.fromWithout = true;
    pDir = _dir;
    pX = __id.ox + lengthdir_x(1, _dir);
    pY = __id.oy + lengthdir_y(1, _dir);
    memory[pX - 1][pY - 1] = 0;
    memory[pX][pY - 1] = 0;
    memory[pX + 1][pY - 1] = 0;
    memory[pX - 1][pY] = 0;
    memory[pX + 1][pY] = 0;
    memory[pX - 1][pY + 1] = 0;
    memory[pX][pY + 1] = 0;
    memory[pX + 1][pY + 1] = 0;
    moved = true;
    _id.visible = false;
}

var _setX = ox;
var _setY = oy;

with (o35_DroppedItem)
{
    with (o35_iSetpiece)
    {
        if (other.ox == ox && other.oy == oy)
        {
            other.ox = _setX;
            other.oy = _setY;
        }
    }
}

var _allSetpieces = o35_Game.floorSetpiece;

with (o35_Game)
{
    muteBGM();
    stateBGM = 0;
}

if (o35_Game.pX != o35_Game.pXprev || o35_Game.pY != o35_Game.pYprev)
{
    var _dirFrom = point_direction(o35_Game.pXprev, o35_Game.pYprev, o35_Game.pX, o35_Game.pY);
    
    if (!(_allSetpieces.exitDirs & (1 << (_dirFrom div 90))))
        _allSetpieces.exitDirs += 1 << (_dirFrom div 90);
}

event_user(2);

if (o35_Game.pX == ox && o35_Game.pY == oy)
{
    interactName = interactInside;
    
    if (fromWithout)
    {
        canExamine = true;
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, roomLook[1]);
    }
    
    fromWithout = false;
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

visible = true;

with (o35_Game)
    event_user(2);

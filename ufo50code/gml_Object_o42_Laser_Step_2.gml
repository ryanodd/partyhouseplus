if (disableAll)
    exit;

if (deltaX > 0 && deltaY < 0)
    imageAngle = 0;

if (deltaX > 0 && deltaY > 0)
    imageAngle = 270;

if (deltaX < 0 && deltaY < 0)
    imageAngle = 90;

if (deltaX < 0 && deltaY > 0)
    imageAngle = 180;

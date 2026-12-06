if (disableAll)
    exit;

if (abs(deltaY) > abs(deltaX) || deltaX > 0)
    faceDirection = RIGHT;
else
    faceDirection = LEFT;

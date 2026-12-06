if (disableAll)
    exit;

event_inherited();

if (justDeflected)
{
    justDeflected = false;
    deflected = true;
    deltaX *= -0.5;
    deltaY = -4 * (GRAVITY / abs(GRAVITY));
    GRAVITY = 0.25 * (GRAVITY / abs(GRAVITY));
    TERMINAL_VELOCITY = 6;
    harm = HARMLESS;
    exit;
}

if (!deflected)
{
    if (bboxBottom() >= o42_Game.BOTTOM_BOUNDARY)
        instance_destroy();
    
    if (bbox_top < o42_Game.TOP_BOUNDARY)
        instance_destroy();
    
    if (bbox_left < o42_Game.LEFT_BOUNDARY)
        instance_destroy();
    
    if (bboxRight() >= o42_Game.RIGHT_BOUNDARY)
        instance_destroy();
}

if (deflected)
{
    TERMINAL_VELOCITY = 6;
    harm = HARMLESS;
    gravityOn = true;
    ignoreFloor = true;
    ignoreWalls = true;
}

if (y >= 216)
{
    instance_destroy();
    exit;
}

if (y <= -8)
{
    instance_destroy();
    exit;
}

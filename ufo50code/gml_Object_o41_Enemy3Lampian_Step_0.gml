if (disableMovement)
    exit;

if (command && driftTimer < 32)
{
    underControl = true;
    driftTimer = -500;
    command = false;
}

if (underControl)
    harmful = false;

event_inherited();

if (scrOnScreenEx(0))
    hasBeenOnScreen = true;

if (!scrOnScreenEx(32) && hasBeenOnScreen)
{
    instance_destroy();
    exit;
}

var playerStill = true;

with (o41_Mini)
{
    if (deltaX != 0 || deltaY != 0 || fire1 || fire2 || holdUp || holdDown || holdLeft || holdRight)
        playerStill = false;
}

if (playerStill)
    stillTimer++;
else
    stillTimer = 0;

driftTimer++;

if (driftTimer == 1)
{
    if (verify(o41_Mini))
        moveDirection = scrQuantize(point_direction(x, y, o41_Mini.x, o41_Mini.y), 45);
    else
        moveDirection = scrChoose(0, 45, 90, 135, 180, 225, 270, 315);
    
    if (verify(scr41_ObjectGetRider(id)))
        moveDirection = 270;
    
    if (stillTimer > 80)
        moveDirection += 180;
    
    if (stillTimer == 0 || stillTimer > 80)
    {
        scrJPlat_Accelerate(id, 2 * dcos(moveDirection), -2 * dsin(moveDirection), 1, false);
    }
    else
    {
        deltaX = 0;
        deltaY = 0;
    }
}

if (driftTimer > 32)
    driftTimer = 0;

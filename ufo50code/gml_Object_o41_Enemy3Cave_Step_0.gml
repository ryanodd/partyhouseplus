if (disableMovement)
    exit;

if (command && driftTimer < 60)
{
    underControl = true;
    
    with (o41_Mini)
        other.moveDirection = 90;
    
    driftTimer = 60;
    command = false;
    
    if (hp < 0.4)
        scrFX(s41_MothSweat, 0.3, x, y);
    
    hp -= 0.06;
}

if (underControl)
    harmful = false;

event_inherited();

if (scr41_OnScreen(id))
    driftTimer++;
else
    driftTimer = 0;

if (driftTimer < 60)
{
    deltaX = 0;
    deltaY = 0;
    
    if (underControl)
        driftTimer = 0;
}

if (driftTimer == 60)
{
    var _exploit = false;
    
    if (verify(o41_Mini) && !o41_Mini.onGround && o41_Mini.y < y && abs(o41_Mini.x - x) <= 24)
        _exploit = true;
    
    if (verify(o41_Mini) && !_exploit)
        moveDirection = scrQuantize(point_direction(x, y, o41_Mini.x, o41_Mini.y), 45);
    else
        moveDirection = scrChoose(0, 45, 90, 135, 180, 225, 270, 315);
    
    if (verify(scr41_ObjectGetRider(id)))
        moveDirection = 270;
}

if (driftTimer > 60)
{
    scrJPlat_Accelerate(id, 1.5 * dcos(moveDirection), -1.5 * dsin(moveDirection), 1, false);
    
    if (driftTimer > 80)
    {
        driftTimer = 0;
        deltaX = 0;
        deltaY = 0;
    }
}

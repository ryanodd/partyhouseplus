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
    
    hp -= 0.01;
}

if (underControl)
    harmful = false;

faceDirection = RIGHT;
image_xscale = 1;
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
    moveDirection = scrChoose(0, 0, 45, 90, 135, 180, 180, 225, 270, 315);
    
    if (verify(scr41_ObjectGetRider(id)))
        moveDirection = 270;
}

if (driftTimer > 60)
{
    scrJPlat_Accelerate(id, 1 * dcos(moveDirection), -1 * dsin(moveDirection), 1, false);
    
    if (driftTimer > 80)
        driftTimer = 0;
}

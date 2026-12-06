if (disableMovement)
    exit;

timer++;

if (timer >= 1600)
{
    var parent = instance_create(x, y, o41_Enemy8Cave);
    scrJPlat_ObjectExitWall(parent, 1);
    instance_destroy();
}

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
    moveDirection = scrChoose(0, 45, 90, 135, 180, 225, 270, 315);
    
    if (verify(scr41_ObjectGetRider(id)))
        moveDirection = 270;
}

if (driftTimer > 60)
{
    scrJPlat_Accelerate(id, 1 * dcos(moveDirection), -1 * dsin(moveDirection), 1, false);
    
    if (driftTimer > 80)
        driftTimer = 0;
}

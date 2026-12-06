if (disableMovement)
    exit;

if (command && onGround)
{
    underControl = true;
    hopTimer = 200;
    command = false;
}

if (underControl)
    harmful = false;

if (onGround)
    willFlip = true;

if (willFlip && !onGround && (gravDir * deltaY) > 0)
{
    yFlip *= -1;
    GRAVITY *= -1;
    gravDir *= -1;
    willFlip = false;
    
    with (point)
        image_yscale *= -1;
}

event_inherited();

if (onGround && !underControl)
    hopTimer++;

if (hopTimer >= 200)
{
    if (scrOnScreenEx(32))
    {
        with (o41_Game)
            scrSfx(soundEnemy6Jump, 34, false, false);
    }
    
    hopTimer = 0;
    scrJPlat_Accelerate(id, 0, -gravDir * 6, 0, false);
}

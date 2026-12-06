if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    
    if (onGround)
    {
        scrJPlat_Accelerate(id, 0, -4, faceDirection, false);
        hopTimer = 0;
    }
    
    command = false;
}

if (underControl)
    harmful = false;

event_inherited();

if (scr41_OnScreen(id) && onGround && !underControl)
    hopTimer++;

if (scr41_OnScreen(id) && onGround && !underControl && verify(o41_Mini) && hopTimer == 100)
{
    with (o41_Game)
        scrSfx(soundEnemy1Shoot, 32, false, false);
    
    if (o41_Mini.x < x)
        faceDirection = LEFT;
    else
        faceDirection = RIGHT;
    
    var shot = scr41_FireProjectile(o41_EnemyProjectile, x, y + 2, faceDirection * 3, 0);
    
    with (shot)
        damage *= 2;
}

if (hopTimer >= 250)
{
    with (o41_Game)
        scrSfx(soundEnemy1Jump, 30, false, false);
    
    hopTimer = 0;
    
    with (o41_Mini)
    {
        if (x < other.x)
            other.faceDirection = LEFT;
        else
            other.faceDirection = RIGHT;
    }
    
    scrJPlat_Accelerate(id, 2, -4, faceDirection, false);
}

if (bounceX > 0)
    faceDirection = RIGHT;

if (bounceX < 0)
    faceDirection = LEFT;

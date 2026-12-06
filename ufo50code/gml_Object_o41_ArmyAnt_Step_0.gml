if (disableMovement)
    exit;

var target = instance_nearest(x, y, o41_PlasmoidFighter);

if (!verify(target))
    target = o41_PlasmageEnemy;

if (!verify(target))
    target = o41_Mini;

if (scrOnScreenMargin(80, 0))
    timer++;

if (command)
{
    underControl = true;
    
    with (o41_Mini)
        other.faceDirection = faceDirection;
    
    alwaysShooting = !alwaysShooting;
    command = false;
}

if (underControl)
    harmful = false;

if (alwaysShooting)
{
    if (timer < (WALK_TIME + 8))
        timer = WALK_TIME + 8;
    
    if (timer > (WALK_TIME + STOP_TIME + 16))
        timer = WALK_TIME + 8;
}
else if (underControl)
{
    if (timer < WALK_TIME)
        timer = WALK_TIME;
    
    if (timer >= (WALK_TIME + STOP_TIME))
        timer = WALK_TIME;
}

event_inherited();

if (scrOnScreenMargin(80, 0))
{
    if (timer < WALK_TIME)
        mode = PATROL;
    
    if (timer >= WALK_TIME && timer < (WALK_TIME + STOP_TIME))
    {
        if (!underControl)
        {
            with (target)
            {
                if (abs(y - other.y) <= 32)
                {
                    if (x >= other.x)
                        other.faceDirection = RIGHT;
                    else
                        other.faceDirection = LEFT;
                }
            }
        }
        
        mode = STOP;
    }
    
    if (timer == (WALK_TIME + STOP_TIME))
    {
        if (scr41_OnScreen(id))
        {
            with (o41_Game)
                scrSfx(soundGunShoot, 60);
        }
        
        var shot = scr41_FireProjectile(o41_Bullet, x + (17 * faceDirection), y + 3, 5 * faceDirection, 0);
        
        with (shot)
            damage = other.damage;
    }
    
    if (timer >= (WALK_TIME + STOP_TIME + SHOOT_TIME))
        timer = 0;
}

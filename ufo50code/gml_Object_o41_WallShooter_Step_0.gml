if (disableMovement)
    exit;

if (!verify(o41_Mini))
    exit;

if (deathTimer)
{
    deathTimer--;
    
    if (deathTimer == 0)
    {
        with (o41_Game)
            scrSfx(soundObjectBreak[0], 65);
        
        scrFX(s41_Explosion, 0.1, x - 8, y);
        var otherShooter = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, o41_WallShooter, 0, 1);
        
        with (otherShooter)
            instance_destroy();
        
        instance_destroy();
    }
    
    exit;
}

if (abs(y - o41_Mini.y) <= 96 && scrOnScreenEx(384) && ((x < o41_Mini.x && faceDirection == 1) || (x > o41_Mini.x && faceDirection == -1)))
{
    depth = 15;
    shootTimer++;
}
else if (shootTimer >= 120)
{
    depth = 15;
    shootTimer++;
}
else
{
    shootTimer = scrIRandomRange(0, 64);
    depth = 20;
}

if (shootTimer < 120)
{
    image_speed = 0;
    image_index = 0;
}
else
{
    image_speed = 0.1;
}

if (shootTimer >= 184)
{
    if (scrOnScreenEx(32))
    {
        with (o41_Game)
            scrSfx(soundWallShooterShoot, 32, false, false);
    }
    
    shootTimer = 0;
    image_index = 0;
    var proj = scr41_FireProjectile(o41_EnemyProjectile, x + (24 * faceDirection), y + 8, faceDirection * 4, 0);
    
    with (proj)
    {
        fliesOffScreen = true;
        damage = 2;
    }
}

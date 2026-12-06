if (disableMovement)
    exit;

event_inherited();

if (scrOnScreenEx(16))
{
    timer++;
    
    if (timer == 60)
    {
        with (o41_Game)
            scrSfx(soundTankShoot, 61);
        
        var shot = scr41_FireProjectile(o41_TankShot, x + (32 * faceDirection), y - 8, 5 * faceDirection, 0);
    }
    
    if (timer <= 120)
        mode = STOP;
    
    if (timer > 120)
        mode = PATROL;
    
    if (timer >= 260)
        timer = 0;
}

if (!verify(o41_Mini))
    exit;

if (disableMovement)
    exit;

event_inherited();

if (scr41_OnScreen(id))
{
    if ((o41_Mini.x >= x && faceDirection == RIGHT) || (o41_Mini.x <= x && faceDirection == LEFT))
    {
        if (abs(o41_Mini.y - y) <= 32)
        {
            shootTimer++;
            
            if (shootTimer >= 50)
            {
                with (o41_Game)
                    scrSfx(soundGunShoot, 60);
                
                scr41_FireProjectile(o41_Bullet, x + (12 * faceDirection), y + 4, 4 * faceDirection, 0);
                image_index = 1;
                shootTimer = -50;
            }
            else if (shootTimer >= 0)
            {
                image_index = 0;
            }
        }
    }
}

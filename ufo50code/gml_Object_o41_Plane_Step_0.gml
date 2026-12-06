if (disableMovement)
    exit;

event_inherited();
deltaY = 0;

if (scrOnScreenEx(48))
{
    timer++;
    
    if (timer == 30 || timer == 50 || timer == 70)
        scr41_FireProjectile(o41_Bomb, x, y + 8, 0, 0);
    
    if (timer >= 130)
        timer = 0;
}

if (scr07_CheckEnemyFreeze(true, true, true))
    exit;

event_inherited();

if (on_ground)
{
    if (shotCount-- <= 0)
    {
        if (verify(o07_Player))
            scrCreateBullet(o07__EnemyShot, x, y, point_direction(x, y, o07_Player.x, o07_Player.y), o07_Player.x, o07_Player.y, 3);
        
        shotCount = shotCountMax;
    }
}

event_inherited();

if (yy > 75)
{
    if (!warnSound)
    {
        with (o47_Control)
            scrSfx(soundEnemyWarn, 40);
        
        warnSound = true;
    }
    
    ysp *= 0.97;
    warningflash += (0.5 - clamp(ysp, 0, 0.25));
    
    if (warningflash > 1)
        warningflash -= 2;
    
    if (abs(ysp) < 0.1)
    {
        with (o47_Control)
            scrSfx(soundEnemyExplodeAttack, 60, false, false);
        
        var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);
        _dir = clamp(_dir, 225, 315);
        scr47EnemyBullet(x, y, _dir, 1.5, 1, 45, id);
        event_user(0);
    }
}

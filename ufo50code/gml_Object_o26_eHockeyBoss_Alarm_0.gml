if (blink > 0)
{
    alarm[0] = 60;
    exit;
}

if (verify(player))
{
    with (o26__Game)
        scrSfx(soundBoss3Attack, 60);
    
    sprite_index = s26_eHockeyBossHit;
    var _yShot = y + 24;
    var _shotDir = point_direction(x, _yShot, player.x, player.y);
    _shotDir = scrQuantize(_shotDir, 15);
    var _shot = instance_create(x, _yShot, o26_shotPuck);
    _shot.direction = _shotDir;
    _shot.speed = 2;
    scrFX(s26_FxPow, 1/3, x, _yShot);
}

alarm[0] = 240;
alarm[2] = 60;

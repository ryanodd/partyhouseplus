if (verify(player))
{
    with (o26__Game)
        scrSfx(soundBoss2Attack, 60);
    
    var _shotDir = point_direction(x, y, player.x, player.y);
    _shotDir = scrQuantize(_shotDir, 15);
    var _shot = instance_create(x, y, o26_shotDrink);
    _shot.direction = _shotDir;
    _shot.speed = 2;
}

alarm[0] = 120;

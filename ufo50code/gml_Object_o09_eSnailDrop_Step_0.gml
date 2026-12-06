if (!instance_exists(o09__Game))
    exit;

if (falling)
    bodyY += 8;

var _player = instance_place(x, y, oPlayer);

if (instance_exists(_player))
{
    var _yTest = abs((y + 28) - oPlayer.y);
    
    if (bodyY > -40 && _yTest < 12 && _player.zVel == 0 && _player.animState != UnknownEnum.Value_13 && _player.animState != UnknownEnum.Value_15 && _player.animState != UnknownEnum.Value_17)
    {
        scr09_HitSound(1);
        scr09_DoDamageToPlayer(_player, 20);
        
        if (o09__Game.hitStopCount == 0)
        {
            o09__Game.hitStopCount = o09__Game.hitStopCountMax;
            scrFFrame(8);
        }
        
        if (x < _player.x)
            _player.hspd = 1;
        else
            _player.hspd = -1;
        
        with (_player)
        {
            event_user(1);
            event_user(5);
        }
    }
}

if (bodyY >= 0)
{
    with (o09__Game)
        scrSfx(soundSnailLand, 50, false, false);
    
    instance_create(x, y + 28, o09_eSnailAppear);
    instance_destroy();
}

enum UnknownEnum
{
    Value_13 = 13,
    Value_15 = 15,
    Value_17 = 17
}

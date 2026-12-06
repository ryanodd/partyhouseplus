var player = instance_place(x, y, o07_Player);
var _playerAccess = false;

if (verify(player))
{
    if (!player.flip)
        _playerAccess = true;
}

if (_playerAccess || accessGrant > o07__Game.clearanceLevel)
{
    if (sprite_index == spriteOff)
    {
        if (percentageReq > 0)
            event_perform(ev_alarm, 0);
        
        sprite_index = spriteOn;
    }
}
else
{
    sprite_index = spriteOff;
}

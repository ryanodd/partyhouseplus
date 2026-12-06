with (o47_Control)
{
    mute(soundUfoEnter);
    mute(soundUfoShot);
    scrSfx(soundUfoDie, 55);
}

var _dir = scrIRandomRange(0, 23) * 15;

for (var i = 0; i < 5; i++)
{
    _dir += (i * 72);
    var _x = round(x + lengthdir_x(32, _dir));
    var _y = round(y + lengthdir_y(32, _dir));
    scrFX(s47_UfoExplode, 0.5, _x, _y);
}

event_inherited();

event_inherited();
var dir2p = 0;

if (verify(oPlayer))
    dir2p = point_direction(x, y, oPlayer.x, oPlayer.y);

motion_add(dir2p, 0.05);

if (!imin)
{
    if (x > 16 && x < (room_width - 1) && y > 16)
        imin = true;
}

if (imin)
{
    var _otherMagnen = instance_place(x, y, o47_Magnen);
    
    if (verify(_otherMagnen))
        motion_add(point_direction(_otherMagnen.x, _otherMagnen.y, x, y), speed / 2);
    
    if (x < 16)
        motion_add(0, speed);
    
    if (x > (room_width - 16))
        motion_add(180, speed);
    
    if (y < 16)
        motion_add(270, speed);
    
    if (y > 166)
    {
        with (o47_Control)
            scrSfx(soundEnemyBounceSoft[scrChoose(0, 1, 2)], 40);
        
        motion_add(90, speed * 2);
        y = 166;
    }
}

speed = clamp(speed, -maxsp, maxsp);

if (hit)
{
    hit = false;
    var _bouncedir = dir2p - 180;
    _bouncedir = scrWrap(_bouncedir, 360);
    
    if (_bouncedir < 20)
        _bouncedir += 10;
    else if (_bouncedir < 180 && _bouncedir > 160)
        _bouncedir -= 10;
    
    motion_set(_bouncedir, maxsp);
}

if (hitstun)
{
    x = px;
    y = py;
}
else
{
    px = x;
    py = y;
}

if (verify(oPlayer))
{
    if (x > oPlayer.x)
        image_xscale = -1;
    else
        image_xscale = 1;
}

if (hp < (hpdefault / 2))
    sprite_index = s47_GabumonDamaged;

image_index %= 2;

for (var i = 12; i > 0; i--)
{
    xTrail[i] = xTrail[i - 1];
    yTrail[i] = yTrail[i - 1];
}

xTrail[0] = round(x);
yTrail[0] = round(y);

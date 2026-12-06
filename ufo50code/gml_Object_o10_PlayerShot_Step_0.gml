if (!scrOnScreenEx(0))
    instance_destroy();

if (tBubble++ >= 2)
{
    tBubble = 0;
    
    if ((faceLeft && sign(hspeed) == -1) || (!faceLeft && sign(hspeed) == 1))
    {
        if (scrIRandom(speed) < 2)
        {
            var xb = x + scrIRandomRange(-4, 4);
            var yb = y + scrIRandomRange(-4, 4);
            var b = instance_create(xb, yb, o10_fxBubbleSmall);
            b.life = 10 + scrIRandom(10);
        }
    }
}

var _target = -4;
var _dist = 120;

with (o10__Enemy)
{
    if (visible && sprite_index != s10_OctoVanish && invincibility == 0 && point_distance(x, y, other.x, other.y) < _dist && abs(angle_difference(point_distance(other.x, other.y, x, y), other.shotDir)) < (90 + (90 * o10_Game.aimSys)) && !collision_line(x, y, other.x, other.y, obj_floor, true, false))
    {
        _target = id;
        _dist = point_distance(x, y, other.x, other.y);
    }
}

if (_target == -4)
    shotDir += (scrRandomRange(-2, 2) * !o10_Game.aimSys);
else if (scrDistanceToObject(_target) < (32 + (64 * o10_Game.aimSys)) && _target.hp > 0 && abs(angle_difference(shotDir, point_direction(x, y, _target.x, _target.y))) < (45 + (90 * o10_Game.aimSys)))
    shotDir -= clamp(angle_difference(shotDir, point_direction(x, y, _target.x, _target.y)), -shotTurn, shotTurn);
else
    shotDir += (scrRandomRange(-shotTurn, shotTurn) * !o10_Game.aimSys);

while (shotDir < 0)
    shotDir += 360;

while (shotDir > 360)
    shotDir -= 360;

if (place_meeting(x, y, obj_floor))
    shotSpeed = approach(shotSpeed, 0.9, 0.3);
else
    shotSpeed = approach(shotSpeed, 5, 0.2);

if (shotSpeed > 1)
    image_angle = round(shotDir / 45) * 45;

hspeed = lengthdir_x(shotSpeed, shotDir);
vspeed = lengthdir_y(shotSpeed, shotDir);
var _c = instance_place(x, y, o10__EnemyCollide);

if (_c != -4)
{
    if (_c.shotDestroy)
    {
        with (_c)
        {
            for (var i = 0; i < 8; i += 1)
            {
                with (instance_create(x + lengthdir_x(8, i * 45), y + lengthdir_y(8, i * 45), oFX_Delay))
                {
                    alarm[0] = i * 2;
                    createSpr = sFX_WhiteBall;
                }
            }
        }
        
        instance_destroy(_c);
    }
    
    event_user(0);
}

if (life > 0)
    life -= 1;
else
    event_user(0);

if (place_meeting(x, y, o10_bgSurface))
    event_user(0);

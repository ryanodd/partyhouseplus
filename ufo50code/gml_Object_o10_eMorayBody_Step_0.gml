if (o10_Game.spawnBosses)
    exit;

var _exit = false;

with (o10_eMorayHead)
{
    if (invincibility < 0)
    {
        other.x = x;
        other.y = y;
        other.invincibility = invincibility;
        _exit = true;
    }
}

if (_exit)
    exit;

shake *= -0.9;
blink = max(blink - 1, 0);
invincibility = max(invincibility - 1, 0);

if (hp > 0 && sprite_index == s10_MorayBodyHurt)
    sprite_index = s10_MorayBody;

if (target == -1)
    exit;

if (!instance_exists(target))
{
    hp -= 1;
    exit;
}

if (scrOnScreenEx(0))
{
    with (instance_create(x, y, o10__EnemyCollide))
    {
        sprite_index = other.sprite_index;
        image_index = other.image_index;
        alarm[0] = 1;
    }
}

speed = 0;
var _target_x = target.x;
var _target_y = target.y;
var _dir = point_direction(_target_x, _target_y, x, y);
var _dist = 15;

if (target.object_index == o10_eMorayHead)
{
    _dist = 16;
}
else if (instance_exists(target.target))
{
    var _delta = angle_difference(_dir, point_direction(target.target.x, target.target.y, _target_x, _target_y));
    
    if (abs(_delta) > 45)
        _dir -= clamp(_delta * 0.2, -3, 3);
}

image_speed = 0;

if (sprite_index != s10_MorayTail)
    image_index = _dir / 36;
else
    _dist = 8;

if (distance_to_point(_target_x, _target_y) != _dist)
{
    var _x = _target_x + lengthdir_x(_dist, _dir);
    var _y = _target_y + lengthdir_y(_dist, _dir);
    
    if (!place_meeting(_x, y, obj_floor))
        x = _x;
    else
        x = lerp(x, _x, 0.5);
    
    if (!place_meeting(x, _y, obj_floor))
        y = _y;
    else
        y = lerp(y, _y, 0.5);
}

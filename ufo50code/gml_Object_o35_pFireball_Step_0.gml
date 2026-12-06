if (!instance_exists(o35_Player))
{
    instance_destroy();
    exit;
}
else if (instance_exists(oTextBox))
{
    alarm[0] = 30;
    exit;
}

var _foeExists = false;
var _doesHit = false;
y += yVel;

if (alarm[0] > 25)
    exit;

if (alarm[0] <= 20)
{
    image_index = 53;
    yVel = -3;
}

if (alarm[0] <= 10)
{
    image_index = 52;
    yVel = -2;
}

with (o35__Enemy)
{
    if (hp > 0 && state != UnknownEnum.Value_m99)
    {
        _foeExists = true;
        
        if (abs(x - other.x) < 32 && inForeground)
        {
            if (abs(y - other.y) < 16)
                _doesHit = true;
        }
    }
}

if (_doesHit)
{
    with (o35__Enemy)
    {
        if (abs(x - other.x) < 48)
        {
            if (abs(y - other.y) < 32)
            {
                state = UnknownEnum.Value_4;
                hp = max(hp - 10, 0);
                sprite_index = spriteHurt;
                animState = 0;
                animCount = 30;
                stunCount = 30;
                isBurning = 10;
                attackCount = attackCountMax;
            }
        }
    }
    
    scrFX(sFX_ExplosionBig, 0.5, x, y);
    instance_destroy();
}

if (!_foeExists)
    instance_destroy();

enum UnknownEnum
{
    Value_m99 = -99,
    Value_4 = 4
}

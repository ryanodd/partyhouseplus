if (hitTime > 0)
    hitTime--;

depth = -100;
visible = true;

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

with (o35__Enemy)
{
    if (hp > 0 && state != UnknownEnum.Value_m99)
    {
        _foeExists = true;
        
        if (abs(x - other.x) < 16 && inForeground)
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
        if (abs(x - other.x) < 16)
        {
            if (abs(y - other.y) < 16)
            {
                state = UnknownEnum.Value_4;
                hp = max(hp - attackPow, 0);
                sprite_index = spriteHurt;
                animState = 0;
                animCount = 10;
                stunCount = stunCountShort;
                attackCount = attackCountMax;
            }
        }
    }
    
    scrFX(sFX_ExplosionBig, 0.5, x, y);
    alarm[0] = 35;
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_4 = 4
}

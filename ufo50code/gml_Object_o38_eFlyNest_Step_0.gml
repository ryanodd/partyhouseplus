event_inherited();

if (!active)
    exit;

if (!scrOnScreenEx(16))
    exit;

if (t++ >= 180)
{
    t = 0;
    
    if (instance_number(o38_eFly) < 10)
    {
        var fly = instance_create(x + 8, y + 8, o38_eFly);
        fly.coinValue = 0;
    }
}

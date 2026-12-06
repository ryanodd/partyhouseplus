event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (t++ == 180)
{
    t = 0;
    
    if (scrOnScreenEx(0))
    {
        var missile = instance_create(xd, yd, o46_eMissile);
        missile.direction = dir;
    }
}

event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (!scrOnScreenEx(32))
    exit;

if (t++ == 120)
{
    t = 0;
    instance_create(x, y, o46_eDinoegg);
}

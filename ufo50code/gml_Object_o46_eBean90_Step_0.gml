event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (instance_place(x, y, oBlockPar))
{
    scr46_FxPuff(x, y, 0);
    instance_destroy();
}

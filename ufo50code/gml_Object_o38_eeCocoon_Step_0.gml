event_inherited();
image_index %= 2;

if (!active)
    exit;

if (t-- < 0)
{
    step++;
    
    if ((step == 2 && scrIRandom(1) == 0) || step < 3)
    {
        t = 45;
        
        if (instance_number(o38_eeCoclet) < 8)
        {
            var _x = x + 16 + scrIRandomRange(-6, 6);
            var _y = y + 24 + scrIRandomRange(-12, 12);
            instance_create(_x, _y, o38_eeCoclet);
        }
    }
    else
    {
        step = 0;
        t = 240;
    }
}

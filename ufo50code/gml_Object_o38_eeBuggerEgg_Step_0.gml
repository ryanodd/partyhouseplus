event_inherited();

if (!active)
    exit;

if (xoff == -2)
    xoff = 2;
else if (xoff == 2)
    xoff = 0;

if (state == 0)
{
    if ((x + 8) < ((camera_get_view_x(view_get_camera(0)) + 384) - 16))
        state++;
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        image_index++;
        xoff = -2;
        
        if (step++ >= 1)
        {
            with (o38_Mas)
                scrSfx(soundBuggerEggHatch, 50, false, false);
            
            var b = instance_create(x, y, o38_eeBugger);
            b.state = 1;
            b.t = -20;
            var fx = scrFX(s38_Eggshard, 0.04, x - 4, y - 4);
            fx.direction = 135;
            fx.depth = -1;
            fx.speed = 1/3;
            fx = scrFX(s38_Eggshard, 0.04, x + 4, y - 4);
            fx.direction = 45;
            fx.image_xscale = -1;
            fx.depth = -1;
            fx.speed = 1/3;
            instance_destroy();
        }
    }
}

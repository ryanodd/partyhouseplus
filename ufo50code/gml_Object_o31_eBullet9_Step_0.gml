t = ++t % 8;

if (t == 0)
    rot = scrWrap(rot - 90, 360);

if (lock)
    exit;

yoff -= 1;
depth = -((y + yoff) - camera_get_view_y(view_get_camera(0)));

if (yoff <= 0)
{
    with (o31_Mas)
        scrSfx(soundNecromEggHatch, 40);
    
    var s = instance_create(x - 8, y - 8, o31_eHopper);
    s.sprite_index = s31_eHopperB;
    s.track = true;
    s.dropRate = 0;
    
    for (var i = 0; i < 2; i++)
    {
        var fx = instance_create(x, y, o31_FxEggshell);
        
        with (fx)
        {
            t = 3 * i;
            
            if (i == 1)
                fx.face = 1;
            
            image_index = 1 + i;
            depth = other.depth - 1;
        }
    }
    
    instance_destroy();
}

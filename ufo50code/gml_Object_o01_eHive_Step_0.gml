event_inherited();

if (createCount > 0)
{
    createCount -= 1;
}
else if (instance_exists(o01__Player))
{
    if (point_distance(x, y, o01__Player.x, o01__Player.y) < 128 && instance_number(o01_eDrone) < 6)
    {
        if (scrOnScreenEx(0))
            scrSfx(sfx_buzz00, 20);
        
        var obj = instance_create(x, y, o01_eDrone);
        
        with (obj)
            alarm[0] = 480;
        
        createCount = createCountMax;
    }
}

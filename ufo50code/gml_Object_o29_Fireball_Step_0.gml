var wall = instance_place(x, y, oJPlat___Wall);

if (instance_exists(wall))
{
    with (wall)
        onFire = true;
    
    if (origin != wall.id)
    {
        var flameFX = instance_create(x, y, oEffect);
        
        if (instance_exists(flameFX))
        {
            flameFX.sprite_index = s29_FlameFX;
            flameFX.image_speed = 0.6;
            flameFX.image_angle = image_angle + 90;
        }
        
        instance_destroy();
    }
}

if (!scrOnScreenEx(0))
    instance_destroy();

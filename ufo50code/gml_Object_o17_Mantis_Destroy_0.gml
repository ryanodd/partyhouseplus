event_inherited();

if (instance_exists(pod))
{
    with (pod)
    {
        var fx = instance_create(x, y, o17_Debris);
        fx.sprite_index = sprite_index;
        fx.image_index = 0;
        instance_destroy();
    }
}

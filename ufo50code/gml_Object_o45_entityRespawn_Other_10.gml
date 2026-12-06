with (instance_create(x, y, spawnObj))
{
    image_xscale = other.image_xscale;
    image_yscale = other.image_yscale;
    image_angle = other.image_angle;
}

instance_activate_object(spawnFrom);

with (spawnFrom)
    instance_destroy();

instance_destroy();

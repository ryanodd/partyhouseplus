if (photoed)
{
    instance_create(x, y, o46_LifeItem);
    instance_destroy();
    exit;
}

event_inherited();

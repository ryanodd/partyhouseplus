level += 1;

if (level > 3)
{
    instance_create(x, y, o27__eMush);
    
    with (o27_bgWitch)
        sprite_index = s27_bgWitch;
    
    instance_destroy();
}
else
{
    alarm[1] = animTimer;
}

if (disableMovement)
    exit;

event_inherited();

if (!verify(obj))
{
    instance_destroy();
    exit;
}

if (!obj.on)
{
    sprite_index = s41_Enemy9;
    image_speed = 0.12;
}
else
{
    sprite_index = s41_Enemy9Full;
    image_speed = 0.09;
}

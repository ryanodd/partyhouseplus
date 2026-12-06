if (frozen)
    exit;

event_inherited();

if (image_index == SHRAPNEL_FEATHER)
{
    AIR_RESISTANCE = 1;
    TERMINAL_VELOCITY = 3;
}

timer++;

if (timer >= 4)
{
    image_angle += 90;
    timer = 0;
}

if (y >= room_height)
    instance_destroy();

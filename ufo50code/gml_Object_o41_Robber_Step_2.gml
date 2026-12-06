if (!verify(obj))
{
    instance_destroy();
    exit;
}

if (disableMovement)
    exit;

event_inherited();

if (obj.on)
{
    image_speed = 0.09;
    sprite_index = s41_RobberHolding;
}
else
{
    image_speed = 0.12;
    sprite_index = s41_Robber;
}

var ch = obj.carryHeight + CARRY_HEIGHT_ADJUST;

if (obj.on)
{
    sprite_collision_mask(mask, false, 2, 0, 32 - ch, 15, 44 - ch, 1, 0);
    ADDITIONAL_HEIGHT = addHeight + ch;
}
else
{
    sprite_collision_mask(mask, false, 2, 0, 32, 15, 44, 1, 0);
    ADDITIONAL_HEIGHT = addHeight;
}

if (instance_exists(owner))
{
    x = owner.x + (32 * image_xscale);
    y = owner.y;
    depth = owner.depth - 1;
    inForeground = owner.inForeground;
}

event_inherited();

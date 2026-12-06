if (disableAll)
    exit;

event_inherited();

repeat (4)
{
    if (!collision_rectangle(bbox_left, bbox_bottom, bbox_left + 1, bbox_bottom + 1, o42_Platform, 0, 1) && !collision_rectangle(bbox_left, bbox_bottom, bbox_left + 1, bbox_bottom + 1, o42_PlatformMoving, 0, 1))
    {
        x++;
        aX++;
    }
    
    if (!collision_rectangle(bbox_right - 1, bbox_bottom, bbox_right, bbox_bottom + 1, o42_Platform, 0, 1) && !collision_rectangle(bbox_right - 1, bbox_bottom, bbox_right, bbox_bottom + 1, o42_PlatformMoving, 0, 1))
    {
        x--;
        aX--;
    }
}

if (armed)
{
    image_speed = 0;
    image_index = 0;
    depth = 65;
}

if (instance_place(x, y, o42_ExplosionBig))
    instance_destroy();

function scr41_ObjectGetRect(arg0, arg1, arg2, arg3)
{
    var get = collision_rectangle(arg0, arg1, arg2, arg3, o41__Pickup, 0, 1);
    
    if (!verify(get))
    {
        with (o41__Thrown)
        {
            if (id != other.id)
            {
                if (rectangle_in_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT, arg0, arg1, arg2, arg3))
                    get = id;
            }
        }
    }
    
    if (!verify(get))
    {
        with (o41__PickupCreature)
        {
            if (id != other.id)
            {
                if (rectangle_in_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT, arg0, arg1, arg2, arg3))
                    get = id;
            }
        }
    }
    
    return get;
}

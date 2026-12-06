function scr41_ObjectGetRider(arg0)
{
    with (arg0)
    {
        var rdr = collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top, o41__Pickup, 0, 1);
        
        if (!verify(rdr))
            rdr = collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top, o41__Item, 0, 1);
        
        if (!verify(rdr))
            rdr = collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top, o41_Mini, 0, 1);
        
        if (!verify(rdr))
        {
            with (o41__PickupCreature)
            {
                if (collision_rectangle(bbox_left, bbox_bottom + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT + 1, other, 0, 1))
                    rdr = id;
            }
        }
        
        if (verify(rdr))
        {
            if (!rdr.onGround)
                rdr = -4;
        }
        
        return rdr;
    }
}

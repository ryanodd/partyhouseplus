if (shotSpeed <= 1)
    exit;

with (other)
{
    if (!(place_meeting(x - 16, y, obj_floor) && place_meeting(x + 16, y, obj_floor)))
    {
        instance_destroy();
        
        with (o10__Item)
            set_depth();
    }
}

event_user(0);

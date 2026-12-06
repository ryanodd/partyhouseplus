if (shotSpeed <= 1 || other.currNum < 0)
    exit;

with (other)
{
    if (currNum >= 0)
    {
        instance_destroy();
        
        with (o10__Item)
            set_depth();
    }
}

event_user(0);

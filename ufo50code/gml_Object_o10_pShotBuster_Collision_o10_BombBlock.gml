if (shotSpeed <= 1)
    exit;

with (other)
{
    with (o10_ChainBlock)
    {
        if ((abs(x - other.x) <= 16 && y == other.y) || (abs(y - other.y) <= 16 && x == other.x))
            alarm[0] = 10;
    }
    
    with (o10_ChainBlockMake)
    {
        if ((abs(x - other.x) <= 16 && y == other.y) || (abs(y - other.y) <= 16 && x == other.x))
            alarm[0] = 10;
    }
    
    instance_destroy();
}

event_user(0);

event_inherited();

with (o10_BombBlock)
{
    if (point_distance(x + 8, y + 8, other.x, other.y) <= 24)
    {
        instance_destroy();
        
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
    }
}

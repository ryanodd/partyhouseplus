if (type == 0)
{
    instance_create(other.x, other.y, o25_AntBlackQueen);
    
    with (other)
        instance_destroy();
}

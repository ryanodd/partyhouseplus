exit;

with (o04_Liz)
{
    with (o04_Home)
    {
        other.x = x + 8;
        other.y = y + 8;
    }
    
    with (o04_Enemy)
        instance_destroy();
}

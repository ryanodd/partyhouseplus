if ((x % 16) == 0 && (y % 16) == 0 && (other.x % 16) == 0 && (other.y % 16) == 0)
{
    if (!other.overlapInvincible)
    {
        with (other)
            instance_destroy();
        
        overlapInvincible = true;
    }
    else
    {
        instance_destroy();
    }
}

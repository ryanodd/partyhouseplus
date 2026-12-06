if (stepped)
{
    if (footCount > 0)
        footCount -= 1;
    else if (life > 0)
        life -= 1;
    else
        instance_destroy();
}

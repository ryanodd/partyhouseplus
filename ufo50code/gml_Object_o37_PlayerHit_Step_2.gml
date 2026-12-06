if (speed == 0)
{
    if (life > 0)
        life -= 1;
    else
        instance_destroy();
}

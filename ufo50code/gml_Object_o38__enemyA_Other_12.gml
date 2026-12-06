if (active)
{
    active = false;
    
    if (deletable)
        instance_destroy();
}

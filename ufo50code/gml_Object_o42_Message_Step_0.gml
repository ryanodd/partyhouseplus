if (frameLife)
{
    frameLife--;
    
    if (frameLife == 0)
        instance_destroy();
}

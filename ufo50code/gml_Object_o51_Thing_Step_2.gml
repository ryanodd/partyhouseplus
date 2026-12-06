if (destroyTimer)
{
    destroyTimer--;
    visible = floor(destroyTimer / 16) % 2;
    
    if (destroyTimer == 0)
        instance_destroy();
    
    with (o51_Game)
        waiting = false;
}

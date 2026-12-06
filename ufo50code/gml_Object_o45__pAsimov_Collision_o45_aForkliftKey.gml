if (other.collectible)
{
    with (o45__Game)
        scrSfx(soundCollectKey, 70);
    
    chargeCount = 0;
    in_cutscene = 1;
    
    with (other)
        instance_destroy();
}

if (!deathDrop && hp > 0 && z < 16)
{
    if (other.dropSound)
    {
        with (o09__Game)
            scrSfx(soundDeathDrop, 70);
    }
    
    deathDrop = true;
    event_user(0);
}

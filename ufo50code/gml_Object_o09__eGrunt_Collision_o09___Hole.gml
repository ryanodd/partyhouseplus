if (!deathDrop && z < 16 && !grabbed)
{
    if (other.dropSound)
    {
        with (o09__Game)
            scrSfx(soundDeathDrop, 60);
    }
    
    deathDrop = true;
    vspeed = zVel * -1;
}

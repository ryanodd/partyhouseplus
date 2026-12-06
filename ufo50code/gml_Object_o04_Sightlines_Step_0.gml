with (o04_LandFlash)
{
    if (timer > 0)
    {
        timer--;
        
        if (timer == 0)
            instance_destroy();
    }
    
    if (timer == -1)
    {
        if (ver(o04_Liz))
        {
            if (!o04_Liz.sense)
                instance_destroy();
        }
    }
}

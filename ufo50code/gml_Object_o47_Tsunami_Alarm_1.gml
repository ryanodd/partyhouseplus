if (!birthed)
{
    if (wavecount >= 0)
    {
        if (wavespawndir == 0)
        {
            var son = instance_create(x + 16, y, o47_Tsunami);
            
            if (verify(son))
            {
                son.wavecount = wavecount - 1;
                son.wavespawndir = 1;
            }
            
            son = instance_create(x - 16, y, o47_Tsunami);
            
            if (verify(son))
            {
                son.wavecount = wavecount - 1;
                son.wavespawndir = -1;
            }
        }
        else if (wavespawndir == 1)
        {
            var son = instance_create(x + 16, y, o47_Tsunami);
            
            if (verify(son))
            {
                son.wavecount = wavecount - 1;
                son.wavespawndir = 1;
            }
        }
        else
        {
            var son = instance_create(x - 16, y, o47_Tsunami);
            
            if (verify(son))
            {
                son.wavecount = wavecount - 1;
                son.wavespawndir = -1;
            }
        }
    }
    
    birthed = 1;
}

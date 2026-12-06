function scrPetMakeVisible(arg0)
{
    if (global.all50 > 0)
    {
        with (oPet_Buddy)
            visible = arg0;
        
        with (oPet_Item)
            visible = arg0;
        
        with (oPet_TempObject)
            visible = arg0;
    }
    else
    {
        with (oPet_Buddy)
        {
            visible = arg0;
            z = 1;
            zVel = -2;
            bgZ = 8;
            bgZVel = -4;
        }
        
        with (oPet_Item)
        {
            visible = arg0;
            
            if (canBounce)
            {
                z = 1;
                zVel = -2;
            }
        }
        
        with (oPet_TempObject)
        {
            visible = arg0;
            
            if (canBounce)
            {
                z = 1;
                zVel = -2;
            }
        }
    }
}

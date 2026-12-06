function scr24_SetVisibility(arg0)
{
    switch (arg0)
    {
        case UnknownEnum.Value_0:
            with (o24_ePlant)
                visible = true;
            
            with (o24_eSiner)
                visible = true;
            
            with (o24_eTroll)
                visible = true;
            
            with (o24_Torch)
            {
                if (!point_in_rectangle(x, y, 1344, 3360, 3456, 3584))
                    continue;
                
                visible = true;
            }
            
            break;
        
        case UnknownEnum.Value_1:
            with (o24_ePlant)
                visible = false;
            
            with (o24_eSpewer)
                visible = true;
            
            with (o24_eNest)
                visible = true;
            
            with (o24_eSiner)
                visible = true;
            
            with (o24_eBorkus)
                visible = true;
            
            with (o24_bgMoon)
                visible = true;
            
            with (o24_Torch)
            {
                if (!point_in_rectangle(x, y, 3456, 2912, 5456, 3584))
                    continue;
                
                visible = true;
            }
            
            break;
        
        case UnknownEnum.Value_2:
            with (o24_eSpewer)
                visible = false;
            
            with (o24_eNest)
                visible = false;
            
            with (o24_eSiner)
                visible = false;
            
            with (o24_bgMoon)
                visible = false;
            
            with (o24_eFrogBig)
                visible = true;
            
            with (o24_eBrute)
                visible = true;
            
            with (o24_eTriyeTorso)
                visible = true;
            
            with (o24_eTriyeHead)
                visible = true;
            
            with (o24_Spikes)
                visible = true;
            
            with (o24_SpearTrapSwitch)
                visible = true;
            
            with (o24_SpearTrap)
                visible = true;
            
            with (o24_Torch)
            {
                if (!point_in_rectangle(x, y, 5456, 2912, 7680, 3584))
                    continue;
                
                visible = true;
            }
            
            break;
        
        case UnknownEnum.Value_3:
            with (o24_eFrogBig)
                visible = false;
            
            with (o24_eBrute)
                visible = false;
            
            with (o24_eBat)
                visible = true;
            
            with (o24_eBounce)
                visible = true;
            
            with (o24_eWinger)
                visible = true;
            
            with (o24_Spikes)
                visible = true;
            
            with (o24_SpearTrapSwitch)
                visible = true;
            
            with (o24_SpearTrap)
                visible = true;
            
            with (o24_Torch)
            {
                if (!point_in_rectangle(x, y, 7104, 2464, 8832, 3584))
                    continue;
                
                visible = true;
            }
            
            break;
        
        case UnknownEnum.Value_4:
            with (o24_eBat)
                visible = false;
            
            with (o24_eBounce)
                visible = false;
            
            with (o24_ePlant)
                visible = true;
            
            with (o24_eFish)
                visible = true;
            
            with (o24_eTossa)
                visible = true;
            
            with (o24_ePatroid)
                visible = true;
            
            with (o24_eSnip)
                visible = true;
            
            with (o24_eSpirit)
                visible = true;
            
            with (o24_eGoruk)
                visible = true;
            
            with (o24_bgWaterfall)
                visible = true;
            
            with (o24_bgWaterSplash)
                visible = true;
            
            with (o24_Torch)
            {
                if (!point_in_rectangle(x, y, 6528, 1568, 9216, 2912))
                    continue;
                
                visible = true;
            }
            
            break;
        
        case UnknownEnum.Value_5:
            with (o24_ePlant)
                visible = false;
            
            with (o24_eFish)
                visible = false;
            
            with (o24_eTossa)
                visible = false;
            
            with (o24_ePatroid)
                visible = false;
            
            with (o24_eSnip)
                visible = false;
            
            with (o24_bgWaterfall)
                visible = false;
            
            with (o24_bgWaterSplash)
                visible = false;
            
            with (o24_eDripper)
                visible = true;
            
            with (o24_eBrute)
                visible = true;
            
            with (o24_eSpirit)
                visible = true;
            
            with (o24_eLord)
                visible = true;
            
            with (o24_eLordDrone)
                visible = true;
            
            with (o24_bgStars)
                visible = true;
            
            with (o24_bgStarsBig)
                visible = true;
            
            with (o24_Torch)
            {
                if (!point_in_rectangle(x, y, 9216, 1568, 11920, 1808))
                    continue;
                
                visible = true;
            }
            
            break;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5
}

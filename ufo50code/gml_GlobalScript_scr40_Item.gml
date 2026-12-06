function scr40_Item(arg0)
{
    if (!verify(o40_Mas))
        exit;
    
    if (!verify(oPlayer))
        exit;
    
    with (o40_Mas)
    {
        itemBank[arg0] = true;
        itemsFound[arg0] = true;
        
        switch (arg0)
        {
            case ITEM_BLOOD_SWORD:
                itemBank[ITEM_ROD] = false;
                
                with (oPlayer)
                {
                    weapon = 0;
                    attPower = 2;
                }
                
                break;
            
            case ITEM_NECKLACE:
                with (o40_Platform)
                    state = 1;
                
                break;
            
            case ITEM_CLIMB_CANDY:
                with (oPlayer)
                    climbSpeed = 4;
                
                break;
            
            case ITEM_ROD:
                itemBank[ITEM_BLOOD_SWORD] = false;
                
                with (oPlayer)
                {
                    weapon = 1;
                    attPower = 0;
                }
                
                break;
            
            case ITEM_BAT_ORB:
                with (o40_BatFriend)
                {
                    visible = true;
                    state = 10;
                }
                
                break;
        }
    }
}

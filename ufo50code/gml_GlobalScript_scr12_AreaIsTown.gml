function scr12_AreaIsTown(arg0)
{
    switch (arg0)
    {
        case AREA_PLEASANT:
        case AREA_SANTONIO:
        case AREA_HESTON:
        case AREA_AUSTER:
        case AREA_RIOVALLE:
        case AREA_ELPASAJE:
        case AREA_LAWBUCK:
        case AREA_AGARTHA:
        case AREA_FRANCESCO_OUTSIDE:
            return true;
        
        case AREA_FORTJASON:
            if (storyFort >= 2)
                return true;
            
            break;
    }
    
    return false;
}

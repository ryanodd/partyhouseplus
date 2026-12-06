function scr12_TileCheck(arg0, arg1)
{
    if (room == rm12_CowboysMap)
    {
        if (arg0 < 1088 && arg1 < 512)
            return "GRAY";
        else if (arg0 > 3024 && arg1 < 720)
            return "GRAY";
        else if (arg0 < 2000 && arg1 > 2560)
            return "GRAY";
        else if (arg0 < 512 && arg1 > 1776 && arg1 <= 2160)
            return "GRAY";
        else if (arg0 <= 1184 && arg1 > 2160 && arg1 <= 2560)
            return "GRAY";
        else if (arg0 > 1184 && arg0 < 1712 && arg1 > 2096 && arg1 <= 2560)
            return "GRAY";
        else if (arg0 < 2000 && arg1 > 2560)
            return "GRAY";
        else if (arg0 > 2864 && arg1 > 2400)
            return "GRAY";
        else if (arg0 > 1200 && arg0 < 1808 && arg1 < 352)
            return "GRAY";
        
        if (collision_point(arg0, arg1, o12_mapBrush, false, true))
            return "BRUSH";
    }
    
    if (collision_point(arg0, arg1, o12_mapPoison, false, true))
        return "SWAMP";
    
    return "NONE";
}

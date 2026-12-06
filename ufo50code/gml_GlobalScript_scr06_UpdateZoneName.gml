function scr06_UpdateZoneName(arg0, arg1)
{
    if (room == rm06_Golfania)
    {
        if (arg0 < 1000)
        {
            if (point_in_rectangle(arg0, arg1, 144, 96, 976, 960))
                return "zone_temple";
            
            if (point_in_rectangle(arg0, arg1, 240, 960, 928, 1584))
                return "zone_under_forest_1";
            
            if (point_in_rectangle(arg0, arg1, 752, 1584, 928, 1680))
                return "zone_under_forest_1";
            
            if (point_in_rectangle(arg0, arg1, 240, 1584, 560, 1920))
                return "zone_under_forest_1";
            
            if (point_in_rectangle(arg0, arg1, 784, 2432, 864, 2624))
                return "zone_under_forest_2";
            
            if (point_in_rectangle(arg0, arg1, 480, 2432, 752, 2624))
                return "zone_under_forest_3";
            
            if (point_in_rectangle(arg0, arg1, 240, 2624, 672, 2880))
                return "zone_under_forest_3";
            
            if (point_in_rectangle(arg0, arg1, 208, 2000, 528, 2448))
                return "zone_moebius_cave";
            
            if (point_in_rectangle(arg0, arg1, 544, 2016, 864, 2336))
                return "zone_wet_skimmer_cave";
            
            if (point_in_rectangle(arg0, arg1, 80, 2448, 416, 2624))
                return "zone_mushroom_cave";
            
            if (point_in_rectangle(arg0, arg1, 80, 2624, 240, 3264))
                return "zone_mushroom_cave";
            
            if (point_in_rectangle(arg0, arg1, 240, 2880, 672, 3264))
                return "zone_brake_ball";
            
            if (point_in_rectangle(arg0, arg1, 672, 2624, 992, 3328))
                return "zone_under_sea_1";
        }
        else if (arg0 < 2000)
        {
            if (point_in_rectangle(arg0, arg1, 1632, 1648, 1920, 1840))
                return "zone_start_cave";
            
            if (point_in_rectangle(arg0, arg1, 1280, 1248, 1616, 2224))
                return "zone_under_village";
            
            if (point_in_rectangle(arg0, arg1, 1616, 1248, 1920, 1616))
                return "zone_under_village";
            
            if (point_in_rectangle(arg0, arg1, 1616, 1888, 1936, 2224))
                return "zone_under_village";
            
            if (point_in_rectangle(arg0, arg1, 1120, 2432, 1184, 2624))
                return "zone_under_forest_2";
            
            if (point_in_rectangle(arg0, arg1, 1184, 2432, 1376, 2880))
                return "zone_under_forest_2";
            
            if (point_in_rectangle(arg0, arg1, 1120, 2080, 1280, 2416))
                return "zone_under_south_1";
            
            if (point_in_rectangle(arg0, arg1, 1056, 736, 1312, 1056))
                return "zone_under_green_1";
            
            if (point_in_rectangle(arg0, arg1, 1312, 608, 1584, 1184))
                return "zone_under_green_1";
            
            if (point_in_rectangle(arg0, arg1, 1584, 640, 1920, 928))
                return "zone_under_green_2";
            
            if (point_in_rectangle(arg0, arg1, 1584, 992, 1920, 1184))
                return "zone_under_green_3";
            
            if (point_in_rectangle(arg0, arg1, 1024, 144, 1344, 592))
                return "zone_temple_east";
        }
        else if (arg0 < 3000)
        {
            if (point_in_rectangle(arg0, arg1, 2240, 1648, 2400, 2032))
                return "zone_under_village";
            
            if (point_in_rectangle(arg0, arg1, 2592, 416, 2736, 1088))
                return "zone_cave_hideout";
            
            if (point_in_rectangle(arg0, arg1, 2080, 496, 2560, 752))
                return "zone_under_mountain_1";
            
            if (point_in_rectangle(arg0, arg1, 2656, 336, 2832, 416))
                return "zone_under_mountain_3";
            
            if (point_in_rectangle(arg0, arg1, 2736, 416, 2832, 480))
                return "zone_under_mountain_3";
            
            if (point_in_rectangle(arg0, arg1, 2736, 480, 2960, 608))
                return "zone_under_mountain_3";
            
            if (point_in_rectangle(arg0, arg1, 2320, 2336, 2832, 2720))
                return "zone_under_south_2";
            
            if (point_in_rectangle(arg0, arg1, 2448, 2080, 2832, 2336))
                return "zone_under_south_2";
            
            if (point_in_rectangle(arg0, arg1, 2256, 3040, 2736, 3328))
                return "zone_ocean_cave";
        }
        else
        {
            if (point_in_rectangle(arg0, arg1, 3008, 96, 3776, 288))
                return "zone_under_mountain_2";
            
            if (point_in_rectangle(arg0, arg1, 3008, 288, 3776, 624))
                return "zone_under_mountain_3";
            
            if (point_in_rectangle(arg0, arg1, 3360, 624, 3792, 880))
                return "zone_under_mountain_3";
            
            if (point_in_rectangle(arg0, arg1, 3200, 944, 3616, 1360))
                return "zone_water_ball";
            
            if (point_in_rectangle(arg0, arg1, 3616, 944, 3744, 1232))
                return "zone_water_ball";
            
            if (point_in_rectangle(arg0, arg1, 3616, 1232, 3792, 1360))
                return "zone_under_desert_3";
            
            if (point_in_rectangle(arg0, arg1, 3232, 1360, 3792, 1904))
                return "zone_under_desert_3";
            
            if (point_in_rectangle(arg0, arg1, 3344, 2288, 3728, 2528))
                return "zone_under_desert_sinkhole_2";
            
            if (point_in_rectangle(arg0, arg1, 3328, 2528, 3744, 3312))
                return "zone_sand_ball";
        }
        
        if (arg1 < 1000)
        {
            if (point_in_rectangle(arg0, arg1, 1632, 512, 2048, 640))
                return "zone_under_green_2";
            
            if (point_in_rectangle(arg0, arg1, 1824, 176, 2624, 496))
                return "zone_under_mountain_1";
            
            if (point_in_rectangle(arg0, arg1, 2832, 96, 3008, 480))
                return "zone_under_mountain_2";
            
            if (point_in_rectangle(arg0, arg1, 2736, 624, 3312, 960))
                return "zone_cave_hideout";
        }
        else if (arg1 < 2000)
        {
            if (point_in_rectangle(arg0, arg1, 1920, 1456, 2400, 1648))
                return "zone_under_village";
            
            if (point_in_rectangle(arg0, arg1, 1952, 1792, 2208, 1984))
                return "zone_human_hideout";
            
            if (point_in_rectangle(arg0, arg1, 928, 1104, 1248, 1680))
                return "zone_under_forest_1";
            
            if (point_in_rectangle(arg0, arg1, 2528, 1088, 3072, 1248))
                return "zone_wet_sand_cave";
            
            if (point_in_rectangle(arg0, arg1, 2512, 1360, 3184, 1920))
                return "zone_under_desert_1";
        }
        else if (arg1 < 3000)
        {
            if (point_in_rectangle(arg0, arg1, 1936, 2032, 2400, 2224))
                return "zone_under_village";
            
            if (point_in_rectangle(arg0, arg1, 992, 2656, 1200, 2848))
                return "zone_wise_ball_cave";
            
            if (point_in_rectangle(arg0, arg1, 1280, 2240, 2144, 2416))
                return "zone_under_south_1";
            
            if (point_in_rectangle(arg0, arg1, 1376, 2416, 2144, 2576))
                return "zone_under_south_1";
            
            if (point_in_rectangle(arg0, arg1, 2880, 2240, 3344, 2496))
                return "zone_under_desert_2";
            
            if (point_in_rectangle(arg0, arg1, 2880, 2512, 3248, 2816))
                return "zone_under_desert_sinkhole_1";
            
            if (point_in_rectangle(arg0, arg1, 1424, 2640, 2224, 2912))
                return "zone_under_sea_2";
            
            if (point_in_rectangle(arg0, arg1, 2368, 2816, 3200, 2992))
                return "zone_under_sea_3";
        }
        
        if (point_in_rectangle(arg0, arg1, 864, 1728, 1120, 2624))
            return "zone_under_forest_2";
        
        if (point_in_rectangle(arg0, arg1, 1920, 752, 2512, 1440))
            return "zone_under_green_3";
        
        if (point_in_rectangle(arg0, arg1, 2800, 960, 3072, 1088))
            return "zone_wet_sand_cave";
        
        if (point_in_rectangle(arg0, arg1, 2880, 1920, 3728, 2240))
            return "zone_under_desert_2";
        
        if (point_in_rectangle(arg0, arg1, 992, 2880, 1120, 3328))
            return "zone_under_sea_1";
        
        if (point_in_rectangle(arg0, arg1, 1168, 2912, 2224, 3328))
            return "zone_under_sea_2";
        
        if (point_in_rectangle(arg0, arg1, 2784, 2992, 3200, 3264))
            return "zone_under_sea_3";
    }
    else if (room == rm06_Golfania2)
    {
        if (arg0 < 1000)
        {
            if (point_in_rectangle(arg0, arg1, 240, 864, 832, 2096))
                return "zone_forest";
            
            if (point_in_rectangle(arg0, arg1, 224, 2096, 640, 2432))
                return "zone_forest";
            
            if (point_in_rectangle(arg0, arg1, 832, 1104, 944, 1360))
                return "zone_forest";
        }
        else if (arg0 < 2000)
        {
            if (point_in_rectangle(arg0, arg1, 1472, 1552, 1968, 1856))
                return "zone_village";
            
            if (point_in_rectangle(arg0, arg1, 1024, 96, 1216, 448))
                return "zone_temple_outside";
            
            if (point_in_rectangle(arg0, arg1, 1328, 1856, 1504, 2400))
                return "zone_far_south";
            
            if (point_in_rectangle(arg0, arg1, 1472, 2576, 1616, 2816))
                return "zone_far_south";
            
            if (point_in_rectangle(arg0, arg1, 1312, 2416, 1472, 2880))
                return "zone_far_south";
            
            if (point_in_rectangle(arg0, arg1, 1472, 2912, 1680, 3024))
                return "zone_island_2";
            
            if (point_in_rectangle(arg0, arg1, 1568, 3072, 1856, 3248))
                return "zone_island_1";
            
            if (point_in_rectangle(arg0, arg1, 1536, 928, 1984, 1024))
                return "zone_north";
            
            if (point_in_rectangle(arg0, arg1, 1312, 672, 1424, 784))
                return "zone_north_hill";
        }
        else if (arg0 < 3000)
        {
            if (point_in_rectangle(arg0, arg1, 2144, 2048, 2256, 2256))
                return "zone_south";
            
            if (point_in_rectangle(arg0, arg1, 2272, 2864, 2480, 3024))
                return "zone_island_2";
            
            if (point_in_rectangle(arg0, arg1, 2208, 3072, 2400, 3280))
                return "zone_island_2";
            
            if (point_in_rectangle(arg0, arg1, 2592, 480, 2992, 624))
                return "zone_mountain";
            
            if (point_in_rectangle(arg0, arg1, 2096, 928, 2480, 1680))
                return "zone_east";
            
            if (point_in_rectangle(arg0, arg1, 2144, 1904, 2352, 2032))
                return "zone_east";
            
            if (point_in_rectangle(arg0, arg1, 2416, 816, 2480, 928))
                return "zone_east";
            
            if (point_in_rectangle(arg0, arg1, 2480, 624, 2672, 1024))
                return "zone_east";
            
            if (point_in_rectangle(arg0, arg1, 2480, 1984, 2896, 2400))
                return "zone_desert";
            
            if (point_in_rectangle(arg0, arg1, 2672, 1968, 2928, 1984))
                return "zone_desert";
            
            if (point_in_rectangle(arg0, arg1, 2896, 1984, 2928, 2112))
                return "zone_desert_oasis";
        }
        else
        {
            if (point_in_rectangle(arg0, arg1, 3264, 2928, 3504, 3264))
                return "zone_island_3";
            
            if (point_in_rectangle(arg0, arg1, 3504, 480, 3760, 704))
                return "zone_mountain";
            
            if (point_in_rectangle(arg0, arg1, 3120, 1968, 3440, 2144))
                return "zone_desert";
        }
        
        if (arg1 < 1000)
        {
            if (point_in_rectangle(arg0, arg1, 112, 96, 1024, 864))
                return "zone_temple_outside";
            
            if (point_in_rectangle(arg0, arg1, 1488, 672, 2416, 928))
                return "zone_north";
            
            if (point_in_rectangle(arg0, arg1, 1216, 368, 2416, 672))
                return "zone_north";
            
            if (point_in_rectangle(arg0, arg1, 1712, 128, 2496, 304))
                return "zone_mountain";
            
            if (point_in_rectangle(arg0, arg1, 2496, 0, 3776, 480))
                return "zone_mountain";
            
            if (point_in_rectangle(arg0, arg1, 2992, 480, 3248, 544))
                return "zone_mountain";
        }
        else if (arg1 < 2000)
        {
            if (point_in_rectangle(arg0, arg1, 864, 1600, 1472, 1856))
                return "zone_west";
            
            if (point_in_rectangle(arg0, arg1, 976, 1104, 1584, 1600))
                return "zone_west";
            
            if (point_in_rectangle(arg0, arg1, 1600, 1024, 2080, 1552))
                return "zone_north";
            
            if (point_in_rectangle(arg0, arg1, 1968, 1680, 2496, 1856))
                return "zone_east";
            
            if (point_in_rectangle(arg0, arg1, 2496, 1024, 3776, 1952))
                return "zone_desert";
        }
        else if (arg1 < 3000)
        {
            if (point_in_rectangle(arg0, arg1, 912, 2192, 1312, 2432))
                return "zone_far_south";
            
            if (point_in_rectangle(arg0, arg1, 1504, 2272, 2304, 2576))
                return "zone_far_south";
            
            if (point_in_rectangle(arg0, arg1, 1680, 2752, 2016, 2992))
                return "zone_island_2";
            
            if (point_in_rectangle(arg0, arg1, 2896, 2144, 3456, 2544))
                return "zone_desert";
        }
        
        if (point_in_rectangle(arg0, arg1, 880, 1856, 1328, 2192))
            return "zone_west";
        
        if (point_in_rectangle(arg0, arg1, 832, 864, 1008, 1104))
            return "zone_forest";
        
        if (point_in_rectangle(arg0, arg1, 1536, 1856, 2144, 2240))
            return "zone_south";
        
        if (point_in_rectangle(arg0, arg1, 224, 2432, 1312, 3104))
            return "zone_far_south";
        
        if (point_in_rectangle(arg0, arg1, 2976, 2832, 3264, 3232))
            return "zone_island_3";
        
        if (point_in_rectangle(arg0, arg1, 2928, 1968, 3120, 2112))
            return "zone_desert_oasis";
    }
    
    return "";
}

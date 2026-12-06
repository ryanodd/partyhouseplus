if (state == GAMESTATE_WARP)
{
    playCutscene = CUT_NONE;
    cutsceneTimer = cutsceneTimerMax;
    
    if (oGame.fadeOut)
        exit;
    
    if (oGame.sprite_index != sFadeBlack)
        exit;
    
    state = GAMESTATE_WARP_FINISH;
    bgmTrig = false;
    
    if (allDead)
    {
        room_goto(rm12_Cowboys);
        prevArea = floor((lastChurch - 3) / 10);
        
        if (prevArea < 1)
            prevArea = 1;
        
        area = lastChurch;
        
        if (area == AREA_AUSTER_CHURCH)
        {
            areaX = 3264;
            areaY = 224;
            areaWidth = 384;
            areaHeight = 216;
            
            for (i = 0; i < numPlayers; i++)
            {
                obj = party[i];
                
                if (!feather)
                {
                    obj.hp = obj.hpMax;
                    obj.sp = obj.spMax;
                }
                
                obj.x = 3456;
                obj.y = 320;
                obj.dir = 0;
            }
        }
        else if (area == AREA_FRANCESCO_INSIDE)
        {
            areaX = 2880;
            areaY = 1104;
            areaWidth = 384;
            areaHeight = 448;
            
            for (i = 0; i < numPlayers; i++)
            {
                obj = party[i];
                
                if (!feather)
                {
                    obj.hp = obj.hpMax;
                    obj.sp = obj.spMax;
                }
                
                obj.x = 3056;
                obj.y = 1184;
                obj.dir = 0;
            }
        }
        else
        {
            areaX = 2496;
            areaY = 0;
            areaWidth = 384;
            areaHeight = 216;
            
            for (i = 0; i < numPlayers; i++)
            {
                obj = party[i];
                
                if (!feather)
                {
                    obj.hp = obj.hpMax;
                    obj.sp = obj.spMax;
                }
                
                obj.x = 2672;
                obj.y = 80;
                obj.dir = 0;
            }
        }
        
        if (!feather)
        {
            cost = 0;
            
            for (i = 0; i < numPlayers; i++)
            {
                if (party[i].type == 8)
                    cost += (10 * party[i].level);
                else
                    cost += (20 * party[i].level);
            }
            
            teethPrev = teeth;
            teeth -= max(cost, floor(teeth / 2));
            
            if (teeth < 0)
                teeth = 0;
            
            teethTaken = teethPrev - teeth;
        }
        
        if (dontSave)
            dontSave = false;
        else
            scrSaveGame(0);
        
        exit;
    }
    
    if (trainDestination == 0)
    {
        playCutscene = CUT_TRAIN;
        scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_TRAIN, 2496, 224, 384, 216, 2768, 320, false, false);
        trainDestination = -1;
        exit;
    }
    
    if (trainDestination == 1)
    {
        playCutscene = CUT_TRAIN;
        scr12_WarpSetDest(false, -1, area, AREA_HESTON_TRAIN, 2496, 224, 384, 216, 2768, 320, false, false);
        trainDestination = -1;
        exit;
    }
    
    if (trainDestination == 2)
    {
        playCutscene = CUT_TRAIN;
        scr12_WarpSetDest(false, -1, area, AREA_AUSTER_TRAIN, 2496, 224, 384, 216, 2768, 320, false, false);
        trainDestination = -1;
        exit;
    }
    
    if (trainDestination == 3)
    {
        playCutscene = CUT_TRAIN;
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_TRAIN, 2496, 224, 384, 216, 2768, 320, false, false);
        trainDestination = -1;
        exit;
    }
    
    if (area == AREA_PLEASANT_SALOON)
    {
        prevArea = area;
        area = AREA_PLEASANT;
        areaX = 0;
        areaY = 0;
        areaWidth = 512;
        areaHeight = 288;
        
        with (angel)
            instance_destroy();
        
        if (party[1] == -4)
            numPlayers = 1;
        else if (party[2] == -4)
            numPlayers = 2;
        else if (party[3] == -4)
            numPlayers = 3;
        else
            numPlayers = 4;
        
        for (i = 0; i < numPlayers; i++)
        {
            obj = party[i];
            obj.x = 224;
            obj.y = 64;
            obj.moveTimer = 0;
            obj.deltaX = 0;
            obj.deltaY = 0;
            
            if (i == 0)
                obj.following = -4;
        }
        
        exit;
    }
    
    if (area == AREA_PLEASANT)
    {
        if (scr12_WarpPoint(112, 192))
            scr12_WarpSetDest(false, -1, area, AREA_PLEASANT_SHOP, 2880, 224, 384, 216, 3072, 400, true, false);
        else if (scr12_WarpPoint(336, 208))
            scr12_WarpSetDest(false, -1, area, AREA_PLEASANT_HOTEL, 2112, 0, 384, 216, 2304, 176, false, false);
        else if (scr12_WarpPoint(368, 80))
            scr12_WarpSetDest(false, -1, area, AREA_PLEASANT_CHURCH, 2496, 0, 384, 216, 2688, 176, false, true);
        else if (scr12_WarpPoint(64, 80))
            scr12_WarpSetDest(false, -1, area, AREA_PLEASANT_SHERIFF, 1728, 672, 384, 216, 1920, 848, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2464, 2368, false, false);
        
        exit;
    }
    
    if (area == AREA_SANTONIO)
    {
        if (scr12_WarpPoint(912, 480))
            scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_SHOP, 2880, 224, 384, 216, 3072, 400, true, false);
        else if (scr12_WarpPoint(640, 480))
            scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_HOTEL, 2112, 0, 384, 216, 2304, 176, false, false);
        else if (scr12_WarpPoint(752, 80))
            scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_CHURCH, 2496, 0, 384, 216, 2688, 176, false, true);
        else if (scr12_WarpPoint(608, 112))
            scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_SHERIFF, 1728, 672, 384, 216, 1920, 848, false, false);
        else if (scr12_WarpPoint(864, 384))
            scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_SALOON, 2112, 448, 384, 216, 2304, 624, false, false);
        else if (scr12_WarpPoint(896, 64))
            scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_GUNS, 2880, 0, 384, 216, 3072, 176, true, false);
        else if (scr12_WarpPoint(928, 304))
            scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_BANK, 2880, 448, 384, 216, 3072, 624, false, false);
        else if (scr12_WarpPointEx(640, 656, 352, 352))
            scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_STABLES, 2112, 224, 384, 216, 2304, 400, false, false);
        else if (scr12_WarpPoint(960, 192))
            scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_TRAIN, 2496, 224, 384, 216, 2688, 400, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2560, 1904, false, false);
        
        exit;
    }
    
    if (area == AREA_HESTON)
    {
        if (scr12_WarpPoint(144, 576))
            scr12_WarpSetDest(false, -1, area, AREA_HESTON_SHOP, 2880, 224, 384, 216, 3072, 400, true, false);
        else if (scr12_WarpPoint(432, 576))
            scr12_WarpSetDest(false, -1, area, AREA_HESTON_HOTEL, 2112, 0, 384, 216, 2304, 176, false, false);
        else if (scr12_WarpPoint(64, 448))
            scr12_WarpSetDest(false, -1, area, AREA_HESTON_CHURCH, 2496, 0, 384, 216, 2688, 176, false, true);
        else if (scr12_WarpPoint(224, 384))
            scr12_WarpSetDest(false, -1, area, AREA_HESTON_SHERIFF, 2496, 672, 384, 216, 2688, 848, false, false);
        else if (scr12_WarpPoint(352, 496))
            scr12_WarpSetDest(false, -1, area, AREA_HESTON_SALOON, 3264, 0, 384, 216, 3456, 176, false, false);
        else if (scr12_WarpPoint(64, 576))
            scr12_WarpSetDest(false, -1, area, 36, 2880, 0, 384, 216, 3072, 176, true, false);
        else if (scr12_WarpPoint(416, 368))
            scr12_WarpSetDest(false, -1, area, 37, 2496, 224, 384, 216, 2688, 400, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 3136, 2096, false, false);
        
        exit;
    }
    
    if (area == AREA_AUSTER)
    {
        if (scr12_WarpPoint(432, 784))
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER_ROBBERY, 1728, 448, 384, 216, 1792, 512, false, false);
        else if (scr12_WarpPoint(448, 864))
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER_SHOP, 2880, 224, 384, 216, 3072, 400, true, false);
        else if (scr12_WarpPoint(64, 800))
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER_HOTEL, 2112, 0, 384, 216, 2304, 176, false, false);
        else if (scr12_WarpPoint(320, 720))
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER_SHERIFF, 1728, 672, 384, 216, 1920, 848, false, false);
        else if (scr12_WarpPoint(224, 768))
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER_CHURCH, 3264, 224, 384, 216, 3456, 400, false, true);
        else if (scr12_WarpPoint(256, 720))
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER_CHURCH, 3264, 224, 384, 216, 3536, 272, false, true);
        else if (scr12_WarpPointEx(224, 240, 960, 960))
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER_STABLES, 2112, 224, 384, 216, 2304, 400, false, false);
        else if (scr12_WarpPoint(432, 752))
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER_TRAIN, 2496, 224, 384, 216, 2688, 400, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2528, 1248, false, false);
        
        exit;
    }
    
    if (area == AREA_FORTJASON)
    {
        if (scr12_WarpPoint(160, 1168))
            scr12_WarpSetDest(false, -1, area, AREA_FORTJASON_SHOP, 2880, 224, 384, 216, 3072, 400, true, false);
        else if (scr12_WarpPoint(336, 1168))
            scr12_WarpSetDest(false, -1, area, AREA_FORTJASON_HOTEL, 2112, 0, 384, 216, 2304, 176, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1936, 1056, false, false);
        
        exit;
    }
    
    if (area == AREA_RIOVALLE)
    {
        if (scr12_WarpPoint(1808, 992))
            scr12_WarpSetDest(false, -1, area, AREA_RIOVALLE_SHOP, 2880, 224, 384, 216, 3072, 400, true, false);
        else if (scr12_WarpPoint(1968, 976))
            scr12_WarpSetDest(false, -1, area, AREA_RIOVALLE_HOTEL, 2112, 0, 384, 216, 2304, 176, false, false);
        else if (scr12_WarpPoint(2128, 1008))
            scr12_WarpSetDest(false, -1, area, AREA_RIOVALLE_CHURCH, 2496, 0, 384, 216, 2688, 176, false, true);
        else if (scr12_WarpPoint(2096, 1120))
            scr12_WarpSetDest(false, -1, area, AREA_RIOVALLE_SALOON, 3264, 448, 384, 216, 3456, 624, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1776, 1760, false, false);
        
        exit;
    }
    
    if (area == AREA_ELPASAJE)
    {
        if (scr12_WarpPointEx(1952, 2016, 1408, 1472))
            scr12_WarpSetDest(false, -1, area, AREA_ELPASAJE_WELL, 912, 1056, 384, 216, 1104, 1120, false, false);
        else if (scr12_WarpPoint(1776, 1456))
            scr12_WarpSetDest(false, -1, area, AREA_ELPASAJE_HOTEL, 3264, 896, 384, 216, 3456, 1072, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 800, 1776, false, false);
        
        exit;
    }
    
    if (area == AREA_ELPASAJE_GHOST)
    {
        if (scr12_WarpPoint(2304, 1456))
            scr12_WarpSetDest(false, -1, area, AREA_ELPASAJE_HOTELGHOST, 2112, 0, 384, 216, 2304, 176, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 800, 1776, false, false);
        
        exit;
    }
    
    if (area == AREA_ELPASAJE_WELL)
    {
        scr12_WarpSetDest(false, -1, area, AREA_ELPASAJE, 1728, 1264, 512, 352, 1984, 1424, false, false);
        exit;
    }
    
    if (area == AREA_LAWBUCK)
    {
        if (scr12_WarpPoint(1136, 352))
            scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_SHOP, 2880, 224, 384, 216, 3072, 400, true, false);
        else if (scr12_WarpPoint(1488, 480))
            scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_HOTEL, 2112, 0, 384, 216, 2304, 176, false, false);
        else if (scr12_WarpPoint(1232, 496))
            scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_CHURCH, 2496, 0, 384, 216, 2688, 176, false, true);
        else if (scr12_WarpPoint(1440, 192))
            scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_SHERIFF, 1728, 672, 384, 216, 1920, 848, false, false);
        else if (scr12_WarpPoint(1408, 400))
            scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_SALOON, 3264, 672, 384, 216, 3456, 848, false, false);
        else if (scr12_WarpPoint(1488, 288))
            scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_GUNS, 2880, 0, 384, 216, 3072, 176, true, false);
        else if (scr12_WarpPoint(1136, 192))
            scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_BANK, 2880, 448, 384, 216, 3072, 624, false, false);
        else if (scr12_WarpPointEx(1376, 1392, 0, 48))
            scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_STABLES, 2112, 224, 384, 216, 2304, 400, false, false);
        else if (scr12_WarpPoint(1216, 80))
            scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_TRAIN, 2496, 224, 384, 216, 2688, 400, false, false);
        else if (scr12_WarpPoint(1152, 32))
            scr12_WarpSetDest(false, -1, area, AREA_UNUSED_1, 2112, 672, 384, 216, 2304, 704, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1376, 608, false, false);
        
        exit;
    }
    
    if (area == AREA_AGARTHA)
    {
        if (scr12_WarpPoint(2672, 1152))
            scr12_WarpSetDest(false, -1, area, AREA_AGARTHA_SHOP, 2880, 224, 384, 216, 3072, 400, true, false);
        else if (scr12_WarpPoint(2624, 1008))
            scr12_WarpSetDest(false, -1, area, AREA_AGARTHA_HOTEL, 2112, 0, 384, 216, 2304, 176, false, false);
        else if (scr12_WarpPoint(2400, 1008))
            scr12_WarpSetDest(false, -1, area, AREA_AGARTHA_SALOON, 2880, 672, 384, 216, 3072, 848, false, false);
        else if (scr12_WarpPoint(2320, 1136))
            scr12_WarpSetDest(false, -1, area, AREA_AGARTHA_GUNS, 2880, 0, 384, 216, 3072, 176, true, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 3296, 2608, false, false);
        
        exit;
    }
    
    if (area == AREA_PLEASANT_SHOP)
    {
        scr12_WarpSetDest(false, -1, area, AREA_PLEASANT, 0, 0, 512, 288, 112, 208, false, false);
        exit;
    }
    
    if (area == AREA_PLEASANT_HOTEL)
    {
        if (warpY == 32)
            scr12_WarpSetDest(false, -1, area, AREA_HOTELUP_PLEASANT, 2880, 896, 384, 216, 2928, 976, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_PLEASANT, 0, 0, 512, 288, 336, 224, false, false);
        
        exit;
    }
    
    if (area == AREA_HOTELUP_PLEASANT)
    {
        scr12_WarpSetDest(false, -1, area, AREA_PLEASANT_HOTEL, 2112, 0, 384, 216, 2160, 48, false, false);
        exit;
    }
    
    if (area == AREA_PLEASANT_CHURCH)
    {
        scr12_WarpSetDest(false, -1, area, AREA_PLEASANT, 0, 0, 512, 288, 368, 96, false, false);
        exit;
    }
    
    if (area == AREA_PLEASANT_SHERIFF)
    {
        scr12_WarpSetDest(false, -1, area, AREA_PLEASANT, 0, 0, 512, 288, 64, 96, false, false);
        exit;
    }
    
    if (area == AREA_SANTONIO_SHOP)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SANTONIO, 528, 0, 512, 576, 912, 496, false, false);
        exit;
    }
    
    if (area == AREA_SANTONIO_HOTEL)
    {
        if (warpY == 32)
            scr12_WarpSetDest(false, -1, area, AREA_HOTELUP_SANTONIO, 2880, 896, 384, 216, 2928, 976, false, false);
        else
            scr12_WarpSetDest(false, -1, area, 2, 528, 0, 512, 576, 640, 496, false, false);
        
        exit;
    }
    
    if (area == AREA_HOTELUP_SANTONIO)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SANTONIO_HOTEL, 2112, 0, 384, 216, 2160, 48, false, false);
        exit;
    }
    
    if (area == AREA_SANTONIO_CHURCH)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SANTONIO, 528, 0, 512, 576, 752, 96, false, false);
        exit;
    }
    
    if (area == AREA_SANTONIO_SHERIFF)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SANTONIO, 528, 0, 512, 576, 608, 128, false, false);
        exit;
    }
    
    if (area == AREA_SANTONIO_SALOON)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SANTONIO, 528, 0, 512, 576, 864, 400, false, false);
        exit;
    }
    
    if (area == AREA_SANTONIO_GUNS)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SANTONIO, 528, 0, 512, 576, 896, 80, false, false);
        exit;
    }
    
    if (area == AREA_SANTONIO_BANK)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SANTONIO, 528, 0, 512, 576, 928, 320, false, false);
        exit;
    }
    
    if (area == AREA_SANTONIO_STABLES)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SANTONIO, 528, 0, 512, 576, 656, 368, false, false);
        exit;
    }
    
    if (area == AREA_SANTONIO_TRAIN)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SANTONIO, 528, 0, 512, 576, 960, 208, false, false);
        exit;
    }
    
    if (area == AREA_HESTON_SHOP)
    {
        scr12_WarpSetDest(false, -1, area, AREA_HESTON, 0, 304, 512, 352, 144, 592, false, false);
        exit;
    }
    
    if (area == AREA_HESTON_HOTEL)
    {
        if (warpY == 32)
            scr12_WarpSetDest(false, -1, area, AREA_HOTELUP_HESTON, 2880, 896, 384, 216, 2928, 976, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_HESTON, 0, 304, 512, 352, 432, 592, false, false);
        
        exit;
    }
    
    if (area == AREA_HOTELUP_HESTON)
    {
        scr12_WarpSetDest(false, -1, area, AREA_HESTON_HOTEL, 2112, 0, 384, 216, 2160, 48, false, false);
        exit;
    }
    
    if (area == AREA_HESTON_CHURCH)
    {
        scr12_WarpSetDest(false, -1, area, AREA_HESTON, 0, 304, 512, 352, 64, 464, false, false);
        exit;
    }
    
    if (area == AREA_HESTON_SHERIFF)
    {
        scr12_WarpSetDest(false, -1, area, AREA_HESTON, 0, 304, 512, 352, 224, 400, false, false);
        exit;
    }
    
    if (area == AREA_HESTON_SALOON)
    {
        scr12_WarpSetDest(false, -1, area, AREA_HESTON, 0, 304, 512, 352, 352, 512, false, false);
        exit;
    }
    
    if (area == AREA_HESTON_GUNS)
    {
        scr12_WarpSetDest(false, -1, area, AREA_HESTON, 0, 304, 512, 352, 64, 592, false, false);
        exit;
    }
    
    if (area == AREA_HESTON_TRAIN)
    {
        scr12_WarpSetDest(false, -1, area, AREA_HESTON, 0, 304, 512, 352, 416, 384, false, false);
        exit;
    }
    
    if (area == AREA_AUSTER_SHOP)
    {
        scr12_WarpSetDest(false, -1, area, AREA_AUSTER, 0, 672, 512, 352, 448, 880, false, false);
        exit;
    }
    
    if (area == AREA_AUSTER_HOTEL)
    {
        if (warpY == 32)
            scr12_WarpSetDest(false, -1, area, AREA_HOTELUP_AUSTER, 2880, 896, 384, 216, 2928, 976, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER, 0, 672, 512, 352, 64, 816, false, false);
        
        exit;
    }
    
    if (area == AREA_HOTELUP_AUSTER)
    {
        scr12_WarpSetDest(false, -1, area, AREA_AUSTER_HOTEL, 2112, 0, 384, 216, 2160, 48, false, false);
        exit;
    }
    
    if (area == AREA_AUSTER_SHERIFF)
    {
        scr12_WarpSetDest(false, -1, area, AREA_AUSTER, 0, 672, 512, 352, 320, 736, false, false);
        exit;
    }
    
    if (area == AREA_AUSTER_CHURCH)
    {
        if (warpX == 3536)
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER, 0, 672, 512, 352, 256, 704, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_AUSTER, 0, 672, 512, 352, 224, 784, false, false);
        
        exit;
    }
    
    if (area == AREA_AUSTER_STABLES)
    {
        scr12_WarpSetDest(false, -1, area, AREA_AUSTER, 0, 672, 512, 352, 240, 976, false, false);
        exit;
    }
    
    if (area == AREA_AUSTER_TRAIN)
    {
        scr12_WarpSetDest(false, -1, area, AREA_AUSTER, 0, 672, 512, 352, 432, 768, false, false);
        exit;
    }
    
    if (area == AREA_AUSTER_ROBBERY)
    {
        scr12_WarpSetDest(false, -1, area, AREA_AUSTER_TRAIN, 2496, 224, 384, 216, 2768, 320, false, false);
        exit;
    }
    
    if (area == AREA_FORTJASON_SHOP)
    {
        scr12_WarpSetDest(false, -1, area, AREA_FORTJASON, 0, 1040, 512, 576, 160, 1184, false, false);
        exit;
    }
    
    if (area == 52)
    {
        if (warpY == 32)
            scr12_WarpSetDest(false, -1, area, AREA_HOTELUP_FORTJASON, 2880, 896, 384, 216, 2928, 976, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_FORTJASON, 0, 1040, 512, 576, 336, 1184, false, false);
        
        exit;
    }
    
    if (area == AREA_HOTELUP_FORTJASON)
    {
        scr12_WarpSetDest(false, -1, area, AREA_FORTJASON_HOTEL, 2112, 0, 384, 216, 2160, 48, false, false);
        exit;
    }
    
    if (area == AREA_RIOVALLE_SHOP)
    {
        scr12_WarpSetDest(false, -1, area, AREA_RIOVALLE, 1728, 896, 512, 352, 1808, 1008, false, false);
        exit;
    }
    
    if (area == AREA_RIOVALLE_HOTEL)
    {
        if (warpY == 32)
            scr12_WarpSetDest(false, -1, area, AREA_HOTELUP_RIOVALLE, 2880, 896, 384, 216, 2928, 976, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_RIOVALLE, 1728, 896, 512, 352, 1968, 992, false, false);
        
        exit;
    }
    
    if (area == AREA_HOTELUP_RIOVALLE)
    {
        scr12_WarpSetDest(false, -1, area, AREA_RIOVALLE_HOTEL, 2112, 0, 384, 216, 2160, 48, false, false);
        exit;
    }
    
    if (area == AREA_RIOVALLE_CHURCH)
    {
        scr12_WarpSetDest(false, -1, area, AREA_RIOVALLE, 1728, 896, 512, 352, 2128, 1024, false, false);
        exit;
    }
    
    if (area == AREA_RIOVALLE_SALOON)
    {
        if (scr12_WarpPoint(3456, 480))
        {
            playCutscene = CUT_DANCE;
            
            for (i = 0; i < numPlayers; i++)
            {
                obj = party[i];
                obj.x = 3424;
                obj.y = 560;
            }
        }
        else
        {
            scr12_WarpSetDest(false, -1, area, AREA_RIOVALLE, 1728, 896, 512, 352, 2096, 1136, false, false);
        }
        
        exit;
    }
    
    if (area == AREA_ELPASAJE_HOTEL)
    {
        scr12_WarpSetDest(false, -1, area, AREA_ELPASAJE, 1728, 1264, 512, 352, 1776, 1472, false, false);
        exit;
    }
    
    if (area == AREA_ELPASAJE_HOTELGHOST)
    {
        if (warpY == 32)
            scr12_WarpSetDest(false, -1, area, AREA_HOTELUP_ELPASAJE, 2880, 896, 384, 216, 2928, 976, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_ELPASAJE_GHOST, 2256, 1264, 512, 352, 2304, 1472, false, false);
        
        exit;
    }
    
    if (area == AREA_HOTELUP_ELPASAJE)
    {
        scr12_WarpSetDest(false, -1, area, AREA_ELPASAJE_HOTELGHOST, 2112, 0, 384, 216, 2160, 48, false, false);
        exit;
    }
    
    if (area == AREA_LAWBUCK_SHOP)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1136, 368, false, false);
        exit;
    }
    
    if (area == AREA_LAWBUCK_HOTEL)
    {
        if (warpY == 32)
            scr12_WarpSetDest(false, -1, area, AREA_HOTELUP_LAWBUCK, 2880, 896, 384, 216, 2928, 976, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1488, 496, false, false);
        
        exit;
    }
    
    if (area == AREA_HOTELUP_LAWBUCK)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK_HOTEL, 2112, 0, 384, 216, 2160, 48, false, false);
        exit;
    }
    
    if (area == AREA_LAWBUCK_CHURCH)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1232, 512, false, false);
        exit;
    }
    
    if (area == AREA_LAWBUCK_SHERIFF)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1440, 208, false, false);
        exit;
    }
    
    if (area == AREA_LAWBUCK_SALOON)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1408, 416, false, false);
        exit;
    }
    
    if (area == AREA_LAWBUCK_GUNS)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1488, 304, false, false);
        exit;
    }
    
    if (area == AREA_LAWBUCK_BANK)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1136, 208, false, false);
        exit;
    }
    
    if (area == AREA_LAWBUCK_STABLES)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1392, 64, false, false);
        exit;
    }
    
    if (area == AREA_LAWBUCK_TRAIN)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1216, 96, false, false);
        exit;
    }
    
    if (area == AREA_UNUSED_1)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1152, 16, false, false);
        exit;
    }
    
    if (area == AREA_AGARTHA_SHOP)
    {
        scr12_WarpSetDest(false, -1, area, AREA_AGARTHA, 2256, 896, 512, 352, 2672, 1168, false, false);
        exit;
    }
    
    if (area == AREA_AGARTHA_HOTEL)
    {
        if (warpY == 32)
            scr12_WarpSetDest(false, -1, area, AREA_HOTELUP_AGARTHA, 2880, 896, 384, 216, 2928, 976, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_AGARTHA, 2256, 896, 512, 352, 2624, 1024, false, false);
        
        exit;
    }
    
    if (area == AREA_HOTELUP_AGARTHA)
    {
        scr12_WarpSetDest(false, -1, area, AREA_AGARTHA_HOTEL, 2112, 0, 384, 216, 2160, 48, false, false);
        exit;
    }
    
    if (area == AREA_AGARTHA_SALOON)
    {
        scr12_WarpSetDest(false, -1, area, AREA_AGARTHA, 2256, 896, 512, 352, 2400, 1024, false, false);
        exit;
    }
    
    if (area == AREA_AGARTHA_GUNS)
    {
        scr12_WarpSetDest(false, -1, area, AREA_AGARTHA, 2256, 896, 512, 352, 2320, 1152, false, false);
        exit;
    }
    
    if (area == AREA_FRANCESCO_OUTSIDE)
    {
        if (scr12_WarpPointEx(672, 752, 736, 736))
            scr12_WarpSetDest(false, -1, area, AREA_FRANCESCO_INSIDE, 2880, 1104, 384, 448, 3072, 1504, false, true);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2160, 2640, false, false);
        
        exit;
    }
    
    if (area == AREA_FRANCESCO_INSIDE)
    {
        scr12_WarpSetDest(false, -1, area, AREA_FRANCESCO_OUTSIDE, 528, 592, 384, 216, 720, 752, false, false);
        exit;
    }
    
    if (area == AREA_LOGANS_OUTSIDE)
    {
        if (scr12_WarpPoint(1120, 688))
            scr12_WarpSetDest(false, -1, area, AREA_LOGANS_INSIDE, 2496, 448, 384, 216, 2688, 624, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2080, 2432, false, false);
        
        exit;
    }
    
    if (area == AREA_LOGANS_INSIDE)
    {
        scr12_WarpSetDest(false, -1, area, AREA_LOGANS_OUTSIDE, 928, 592, 384, 216, 1120, 704, false, false);
        exit;
    }
    
    if (area == AREA_SINKHOLE_1)
    {
        if (scr12_WarpPoint(240, 48))
            scr12_WarpSetDest(false, -1, area, AREA_SINKHOLE_2, 0, 224, 384, 1120, 160, 1296, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2976, 2256, false, false);
        
        exit;
    }
    
    if (area == AREA_SINKHOLE_2)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SINKHOLE_1, 0, 0, 384, 216, 240, 64, false, false);
        exit;
    }
    
    if (area == AREA_EASTBRIDGE_BROKEN)
    {
        scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2784, 1952, false, false);
        exit;
    }
    
    if (area == AREA_EASTBRIDGE_FIXED)
    {
        if (scr12_WarpPointEx(1088, 1136, 832, 832))
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2784, 1904, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2784, 1952, false, false);
        
        exit;
    }
    
    if (area == AREA_WESTMINE)
    {
        scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1616, 1936, false, false);
        exit;
    }
    
    if (area == AREA_CACTUSPATCH)
    {
        scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 3648, 1584, false, false);
        exit;
    }
    
    if (area == AREA_BLACKPRISON_1)
    {
        if (scr12_WarpPointEx(1808, 1824, 480, 480))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKPRISON_2, 1920, 0, 768, 672, 2624, 496, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 3312, 816, false, false);
        
        exit;
    }
    
    if (area == AREA_BLACKPRISON_2)
    {
        if (scr12_WarpPointEx(2608, 2624, 512, 512))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKPRISON_1, 1152, 0, 768, 672, 1824, 496, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 3312, 816, false, false);
        
        exit;
    }
    
    if (area == AREA_ROCKYPASS)
    {
        if (scr12_WarpPointEx(3824, 3824, 96, 160))
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2672, 1600, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2496, 1520, false, false);
        
        exit;
    }
    
    if (area == AREA_MOUNTAINMINE_1)
    {
        if (scr12_WarpPoint(176, 1392))
            scr12_WarpSetDest(false, -1, area, AREA_MOUNTAINMINE_2, 0, 1792, 384, 1344, 320, 3104, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1216, 1872, false, false);
        
        exit;
    }
    
    if (area == AREA_MOUNTAINMINE_2)
    {
        if (scr12_WarpPoint(320, 3120))
            scr12_WarpSetDest(false, -1, area, AREA_MOUNTAINMINE_1, 0, 1344, 384, 448, 176, 1408, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1072, 1728, false, false);
        
        exit;
    }
    
    if (area == AREA_ANGELINA_OUTSIDE)
    {
        if (scr12_WarpPointEx(672, 752, 736, 736))
            scr12_WarpSetDest(false, -1, area, AREA_ANGELINA_INSIDE, 1328, 1312, 384, 448, 1520, 1712, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1408, 1200, false, false);
        
        exit;
    }
    
    if (area == AREA_ANGELINA_INSIDE)
    {
        if (scr12_WarpPointEx(1504, 1520, 1328, 1328))
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_ANGELINA_BASEMENT, 3216, 1808, 480, 400, 3504, 1856, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_ANGELINA_OUTSIDE, 528, 592, 384, 216, 720, 752, false, false);
        
        exit;
    }
    
    if (area == AREA_ANGELINA_BASEMENT)
    {
        scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_ANGELINA_INSIDE, 1312, 1312, 384, 448, 1504, 1360, false, false);
        exit;
    }
    
    if (area == AREA_MOUNTAINPASS)
    {
        if (scr12_WarpPointEx(2688, 2688, 288, 384))
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2336, 992, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2752, 976, false, false);
        
        exit;
    }
    
    if (area == AREA_DEATHHEADMINE)
    {
        scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 320, 1360, false, false);
        exit;
    }
    
    if (area == AREA_SERPENTSPATH_1)
    {
        if (scr12_WarpPoint(3760, 2848))
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2912, 912, false, false);
        else if (scr12_WarpPoint(3328, 2480))
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2608, 784, false, false);
        else if (scr12_WarpPoint(2960, 2784))
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2288, 816, false, false);
        else if (scr12_WarpPoint(2608, 2624))
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2112, 688, false, false);
        else if (scr12_WarpPoint(2016, 2480))
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1792, 560, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1776, 832, false, false);
        
        exit;
    }
    
    if (area == AREA_SERPENTSPATH_2)
    {
        if (scr12_WarpPoint(3760, 2240))
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1520, 752, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1360, 848, false, false);
        
        exit;
    }
    
    if (area == AREA_ISLANDHOUSE_OUTSIDE)
    {
        if (scr12_WarpPoint(1520, 928))
            scr12_WarpSetDest(false, -1, area, AREA_ISLANDHOUSE_INSIDE, 2496, 448, 384, 216, 2688, 624, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1712, 848, false, false);
        
        exit;
    }
    
    if (area == AREA_ISLANDHOUSE_INSIDE)
    {
        scr12_WarpSetDest(false, -1, area, AREA_ISLANDHOUSE_OUTSIDE, 1328, 832, 384, 216, 1520, 944, false, false);
        exit;
    }
    
    if (area == AREA_CACTUS_OUTSIDE)
    {
        if (scr12_WarpPointEx(704, 720, 1216, 1216))
            scr12_WarpSetDest(false, -1, area, AREA_CACTUS_INSIDE, 528, 1312, 384, 448, 720, 1712, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1184, 1120, false, false);
        
        exit;
    }
    
    if (area == AREA_CACTUS_INSIDE)
    {
        if (scr12_WarpPoint(1, 1))
            scr12_WarpSetDest(false, -1, area, AREA_CACTUS_INSIDE_ELIXIR, 928, 1312, 384, 448, 1120, 1456, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_CACTUS_OUTSIDE, 528, 1072, 384, 216, 720, 1232, false, false);
        
        exit;
    }
    
    if (area == AREA_CACTUS_INSIDE_ELIXIR)
    {
        if (scr12_WarpPoint(1, 1))
            scr12_WarpSetDest(false, -1, area, AREA_CACTUS_INSIDE, 528, 1312, 384, 448, 720, 1456, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_SPIRITREALM, 2688, 672, 1152, 1120, 3248, 1712, false, false);
        
        exit;
    }
    
    if (area == AREA_SPIRITREALM)
    {
        if (scr12_WarpPoint(3280, 768))
            scr12_WarpSetDest(false, -1, area, AREA_MESCALITO, 2688, 1792, 384, 448, 2880, 2192, false, false);
        else
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_CACTUS_INSIDE_ELIXIR, 928, 1312, 384, 448, 1120, 1712, false, false);
        
        exit;
    }
    
    if (area == AREA_MESCALITO)
    {
        if (scr12_WarpPoint(2864, 1984))
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_CACTUS_INSIDE, 528, 1312, 384, 448, 720, 1456, false, false);
        else
            scr12_WarpSetDest(false, -1, area, AREA_SPIRITREALM, 2688, 672, 1152, 1120, 3280, 784, false, false);
        
        exit;
    }
    
    if (area == AREA_BLACKTOWER_1)
    {
        if (scr12_WarpPointEx(976, 1008, 2800, 2800))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKTOWER_2, 384, 2240, 768, 448, 992, 2368, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 432, 2160, false, false);
        
        exit;
    }
    
    if (area == AREA_BLACKTOWER_2)
    {
        if (scr12_WarpPointEx(736, 768, 2544, 2544))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKTOWER_3, 384, 1792, 768, 448, 752, 2080, false, false);
        else if (scr12_WarpPointEx(976, 992, 2384, 2384))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKTOWER_1, 384, 2688, 768, 448, 992, 2816, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 432, 2160, false, false);
        
        exit;
    }
    
    if (area == AREA_BLACKTOWER_3)
    {
        if (scr12_WarpPointEx(480, 512, 2080, 2080))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKTOWER_4, 384, 1344, 768, 448, 496, 1616, false, false);
        else if (scr12_WarpPointEx(736, 768, 2096, 2096))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKTOWER_2, 384, 2240, 768, 448, 752, 2560, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 432, 2160, false, false);
        
        exit;
    }
    
    if (area == AREA_BLACKTOWER_4)
    {
        if (scr12_WarpPoint(800, 1376))
        {
            playCutscene = CUT_HORSES;
            cutsceneTimer = cutsceneTimerMaxHorses;
            room_goto(rm12_CowboysMap);
            prevArea = area;
            area = AREA_WORLDMAP;
            areaX = 0;
            areaY = 0;
            areaWidth = 3840;
            areaHeight = 3104;
            
            for (i = 0; i < numPlayers; i++)
            {
                obj = party[i];
                obj.x = 432;
                obj.y = 2080;
                obj.origType = obj.type;
                obj.type = 10 + i;
            }
        }
        else
        {
            scr12_WarpSetDest(false, -1, area, AREA_BLACKTOWER_3, 384, 1792, 768, 448, 496, 2096, false, false);
        }
        
        exit;
    }
    
    if (area == AREA_SOUTHMISSION_OUTSIDE)
    {
        if (scr12_WarpPointEx(672, 752, 736, 736))
            scr12_WarpSetDest(false, -1, area, AREA_SOUTHMISSION_INSIDE, 3264, 1104, 384, 448, 3456, 1504, true, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 2688, 2992, false, false);
        
        exit;
    }
    
    if (area == AREA_SOUTHMISSION_INSIDE)
    {
        scr12_WarpSetDest(false, -1, area, AREA_SOUTHMISSION_OUTSIDE, 528, 592, 384, 216, 704, 752, false, false);
        exit;
    }
    
    if (area == AREA_BLACKCITADEL_1)
    {
        if (scr12_WarpPointEx(1360, 1376, 848, 848))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_2, 1152, 1568, 1536, 896, 1376, 1728, false, false);
        else if (scr12_WarpPointEx(1216, 1232, 1040, 1040))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_2, 1152, 1568, 1536, 896, 1232, 1920, false, false);
        else if (scr12_WarpPointEx(1360, 1376, 1120, 1120))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_2, 1152, 1568, 1536, 896, 1376, 2000, false, false);
        else if (scr12_WarpPointEx(1552, 1568, 1200, 1200))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_2, 1152, 1568, 1536, 896, 1568, 2080, false, false);
        else if (scr12_WarpPointEx(1904, 1920, 672, 672))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_3, 1152, 2464, 768, 672, 1536, 3104, false, false);
        else if (scr12_WarpPointEx(2512, 2528, 816, 816))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_2, 1152, 1568, 1536, 896, 2528, 1696, false, false);
        else if (scr12_WarpPointEx(2352, 2368, 992, 992))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_2, 1152, 1568, 1536, 896, 2368, 1872, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 528, 544, false, false);
        
        exit;
    }
    
    if (area == AREA_BLACKCITADEL_2)
    {
        if (scr12_WarpPointEx(1360, 1376, 1744, 1744))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_1, 1152, 672, 1536, 896, 1376, 864, false, false);
        else if (scr12_WarpPointEx(1216, 1232, 1936, 1936))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_1, 1152, 672, 1536, 896, 1232, 1056, false, false);
        else if (scr12_WarpPointEx(1360, 1376, 2016, 2016))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_1, 1152, 672, 1536, 896, 1376, 1136, false, false);
        else if (scr12_WarpPointEx(1552, 1568, 2096, 2096))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_1, 1152, 672, 1536, 896, 1568, 1216, false, false);
        else if (scr12_WarpPointEx(2512, 2528, 1712, 1712))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_1, 1152, 672, 1536, 896, 2528, 832, false, false);
        else if (scr12_WarpPointEx(2352, 2368, 1888, 1888))
            scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_1, 1152, 672, 1536, 896, 2368, 1008, false, false);
        else
            scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 528, 544, false, false);
        
        exit;
    }
    
    if (area == AREA_BLACKCITADEL_3)
    {
        scr12_WarpSetDest(false, -1, area, AREA_BLACKCITADEL_1, 1152, 672, 1536, 896, 1920, 688, false, false);
        exit;
    }
    
    if (area == AREA_GUNSMITH)
    {
        scr12_WarpSetDest(true, rm12_CowboysMap, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1472, 2368, false, false);
        exit;
    }
    
    if (area == AREA_CLOUD9_OUTSIDE)
    {
        if (scr12_WarpPoint(1904, 320))
        {
            scr12_WarpSetDest(false, -1, area, AREA_CLOUD9_INSIDE, 1728, 0, 384, 216, 1920, 176, false, false);
        }
        else
        {
            room_goto(rm12_CowboysMap);
            prevArea = area;
            area = 1000;
            areaX = 0;
            areaY = 0;
            areaWidth = 3840;
            areaHeight = 3104;
            
            for (i = 0; i < numPlayers; i++)
            {
                obj = party[i];
                obj.x = 3712;
                obj.y = 720;
                obj.origType = obj.type;
                obj.type = 10 + i;
            }
        }
        
        exit;
    }
    
    if (area == AREA_CLOUD9_INSIDE)
    {
        scr12_WarpSetDest(false, -1, area, AREA_CLOUD9_OUTSIDE, 1728, 228, 384, 216, 1904, 336, false, false);
        exit;
    }
    
    if (area == AREA_WORLDMAP)
    {
        if (scr12_WarpPointEx(2448, 2464, 0, 2352))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_PLEASANT, 0, 0, 512, 288, 224, 256, false, false);
        }
        else if (scr12_WarpPointEx(2544, 2560, 1888, 1888))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_SANTONIO, 528, 0, 512, 576, 752, 544, false, false);
        }
        else if (scr12_WarpPointEx(3120, 3136, 2080, 2080))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_HESTON, 0, 304, 512, 352, 256, 624, false, false);
        }
        else if (scr12_WarpPointEx(2512, 2528, 1232, 1232))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_AUSTER, 0, 672, 512, 352, 96, 992, false, false);
        }
        else if (scr12_WarpPointEx(1920, 1936, 1024, 1040))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_FORTJASON, 0, 1040, 512, 576, 256, 1584, false, false);
        }
        else if (scr12_WarpPointEx(1760, 1776, 1744, 1744))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_RIOVALLE, 1728, 896, 512, 352, 1984, 1216, false, false);
        }
        else if (scr12_WarpPointEx(784, 800, 1760, 1760))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_ELPASAJE, 1728, 1264, 512, 352, 1984, 1584, false, false);
        }
        else if (scr12_WarpPointEx(1360, 1376, 592, 592))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1376, 544, false, false);
        }
        else if (scr12_WarpPointEx(3280, 3296, 2592, 2592))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_AGARTHA, 2256, 896, 512, 352, 2496, 1216, false, false);
        }
        else if (scr12_WarpPoint(2160, 2624))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_FRANCESCO_OUTSIDE, 528, 592, 384, 216, 720, 784, false, false);
        }
        else if (scr12_WarpPoint(2096, 2432))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_LOGANS_OUTSIDE, 928, 592, 384, 216, 1120, 784, false, false);
        }
        else if (scr12_WarpPointEx(2960, 2976, 2272, 2272))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_SINKHOLE_1, 0, 0, 384, 216, 48, 64, false, false);
        }
        else if (scr12_WarpPoint(2784, 1936))
        {
            if (story > 1)
                scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_EASTBRIDGE_FIXED, 928, 832, 384, 216, 1120, 1024, false, false);
            else
                scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_EASTBRIDGE_BROKEN, 528, 832, 384, 216, 720, 1024, false, false);
        }
        else if (scr12_WarpPoint(2784, 1920))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_EASTBRIDGE_FIXED, 928, 832, 384, 216, 1120, 848, false, false);
        }
        else if (scr12_WarpPoint(1616, 1920))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_WESTMINE, 384, 0, 768, 672, 736, 640, false, false);
        }
        else if (scr12_WarpPoint(3648, 1568))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_CACTUSPATCH, 1328, 592, 384, 216, 1360, 624, false, false);
        }
        else if (scr12_WarpPointEx(3296, 3312, 0, 800))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_BLACKPRISON_1, 1152, 0, 768, 672, 1536, 640, false, false);
        }
        else if (scr12_WarpPointEx(2656, 2656, 1584, 1616))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_ROCKYPASS, 2688, 0, 1152, 216, 3808, 128, false, false);
        }
        else if (scr12_WarpPointEx(2512, 2512, 1504, 1536))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_ROCKYPASS, 2688, 0, 1152, 216, 2704, 112, false, false);
        }
        else if (scr12_WarpPoint(1216, 1856))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_MOUNTAINMINE_1, 0, 1344, 384, 448, 80, 1760, false, false);
        }
        else if (scr12_WarpPoint(1072, 1712))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_MOUNTAINMINE_2, 0, 1792, 384, 1344, 320, 1840, false, false);
        }
        else if (scr12_WarpPoint(1408, 1184))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_ANGELINA_OUTSIDE, 528, 592, 384, 216, 720, 784, false, false);
        }
        else if (scr12_WarpPointEx(2352, 2352, 976, 1008))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_MOUNTAINPASS, 2688, 224, 1152, 448, 2704, 336, false, false);
        }
        else if (scr12_WarpPointEx(2736, 2768, 992, 992))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_MOUNTAINPASS, 2688, 224, 1152, 448, 3728, 240, false, false);
        }
        else if (scr12_WarpPoint(320, 1344))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_DEATHHEADMINE, 384, 672, 768, 672, 752, 1312, false, false);
        }
        else if (scr12_WarpPointEx(2896, 2912, 896, 896))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_SERPENTSPATH_1, 1920, 2464, 1920, 672, 3760, 2896, false, false);
        }
        else if (scr12_WarpPointEx(2592, 2608, 768, 768))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_SERPENTSPATH_1, 1920, 2464, 1920, 672, 3328, 2496, false, false);
        }
        else if (scr12_WarpPointEx(2272, 2288, 832, 832))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_SERPENTSPATH_1, 1920, 2464, 1920, 672, 2960, 2800, false, false);
        }
        else if (scr12_WarpPointEx(2096, 2112, 672, 672))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_SERPENTSPATH_1, 1920, 2464, 1920, 672, 2608, 2640, false, false);
        }
        else if (scr12_WarpPointEx(1776, 1792, 544, 544))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_SERPENTSPATH_1, 1920, 2464, 1920, 672, 2016, 2496, false, false);
        }
        else if (scr12_WarpPointEx(1760, 1776, 816, 816))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_SERPENTSPATH_1, 1920, 2464, 1920, 672, 2016, 3008, false, false);
        }
        else if (scr12_WarpPointEx(1504, 1520, 768, 768))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_SERPENTSPATH_2, 2688, 2240, 1152, 216, 3760, 2256, false, false);
        }
        else if (scr12_WarpPointEx(1344, 1360, 832, 832))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_SERPENTSPATH_2, 2688, 2240, 1152, 216, 2752, 2320, false, false);
        }
        else if (scr12_WarpPoint(1696, 848))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_ISLANDHOUSE_OUTSIDE, 1328, 832, 384, 216, 1520, 1024, false, false);
        }
        else if (scr12_WarpPoint(1184, 1104))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_CACTUS_OUTSIDE, 528, 1072, 384, 216, 720, 1264, false, false);
        }
        else if (scr12_WarpPoint(1504, 128))
        {
            scr12_WarpSetDest(false, -1, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1584, 2944, false, false);
        }
        else if (scr12_WarpPoint(1584, 2928))
        {
            scr12_WarpSetDest(false, -1, area, AREA_WORLDMAP, 0, 0, 3840, 3104, 1504, 144, false, false);
        }
        else if (scr12_WarpPointEx(416, 432, 2144, 2144))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_BLACKTOWER_1, 384, 2688, 768, 448, 768, 3088, false, false);
        }
        else if (scr12_WarpPoint(2688, 2976))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_SOUTHMISSION_OUTSIDE, 528, 592, 384, 216, 720, 784, false, false);
        }
        else if (scr12_WarpPointEx(512, 528, 528, 528))
        {
            scr12_WarpSetDest(true, rm12_CowboysDun, area, AREA_BLACKCITADEL_1, 1152, 672, 1536, 896, 1920, 1520, false, false);
        }
        else if (scr12_WarpPoint(1472, 2352))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_GUNSMITH, 1328, 1072, 384, 216, 1520, 1264, false, false);
        }
        else if (scr12_WarpPoint(3712, 704))
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_CLOUD9_OUTSIDE, 1728, 228, 384, 216, 1904, 416, false, false);
        }
        else
        {
            scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_PLEASANT, 0, 0, 512, 288, 224, 256, false, false);
        }
        
        exit;
    }
    
    exit;
}

if (state == GAMESTATE_WARP_FINISH)
{
    if ((area == AREA_WORLDMAP && prevArea == AREA_ELPASAJE_GHOST) || prevArea == AREA_AUSTER_ROBBERY)
    {
        scr12_MuteBGM();
        bgmTrig = false;
        bgmTrigSuppress = true;
    }
    
    scr12_BGM();
    
    if (playCutscene == CUT_TRAIN && !instance_exists(o12_cutTrain))
    {
        instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o12_cutTrain);
    }
    else if (playCutscene == CUT_HORSES && !instance_exists(o12_cutHorses))
    {
        instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o12_cutHorses);
        instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o12_cutHorsesFront);
        instance_create(camera_get_view_x(view_get_camera(0)) - 128, camera_get_view_y(view_get_camera(0)) + 48, o12_cutHorsesFour);
    }
    else if (playCutscene == CUT_DANCE && !instance_exists(o12_cutDance))
    {
        instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o12_cutDance);
        instance_create(camera_get_view_x(view_get_camera(0)) + 128, camera_get_view_y(view_get_camera(0)) + 128 + 8, o12_cutDancer1);
        instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 128 + 8, o12_cutDancer2);
        instance_create(camera_get_view_x(view_get_camera(0)) + 256, camera_get_view_y(view_get_camera(0)) + 128 + 8, o12_cutDancer3);
    }
    
    with (o12__Warp)
    {
        if (killOnWarp)
            instance_destroy();
    }
    
    if (!oGame.fadeIn && oGame.sprite_index == -1)
    {
        if (playCutscene == CUT_TRAIN)
        {
            if (cutsceneTimer > 0)
            {
                cutsceneTimer -= 1;
            }
            else
            {
                oGame.fadeOut = true;
                state = GAMESTATE_CUTSCENE_FINISH;
            }
        }
        else if (playCutscene == CUT_HORSES)
        {
            if (cutsceneTimer > 0)
            {
                cutsceneTimer -= 1;
            }
            else
            {
                oGame.fadeOut = true;
                state = GAMESTATE_CUTSCENE_FINISH;
            }
        }
        else if (playCutscene == CUT_DANCE)
        {
            if (cutsceneTimer > 0)
            {
                cutsceneTimer -= 1;
            }
            else
            {
                oGame.fadeOut = true;
                state = GAMESTATE_CUTSCENE_FINISH;
            }
        }
        else
        {
            with (o12_DoorSaloon)
                open = false;
            
            if (area == AREA_WORLDMAP)
                o12__Game.partyHeight = 0;
            
            if (returnHorse && horseSteps > 20 && prevArea == AREA_WORLDMAP && scr12_AreaIsTown(area))
            {
                if (rideHorse != HORSE_NOT_RENTED)
                    scrDrawTextBoxSplit(scrString("mount_return_horses"));
                
                rideHorse = HORSE_NOT_RENTED;
                rideHorseToggle = false;
                horseSteps = 0;
                returnHorse = false;
            }
            else if (prevArea == AREA_AUSTER_ROBBERY)
            {
                lastChurch = AREA_AUSTER_CHURCH;
                latestTown = AREA_AUSTER;
                scrDrawTextBoxSplit(scrString("train_auster_free"));
                scrSaveGame(0);
            }
            else if (area == AREA_SANTONIO_TRAIN && playCutscene == CUT_FINAL)
            {
                lastChurch = AREA_SANTONIO_CHURCH;
                latestTown = AREA_SANTONIO;
                scrDrawTextBoxSplit(scrString("train_santonio"));
                playCutscene = CUT_NONE;
                scrSaveGame(0);
            }
            else if (area == AREA_HESTON_TRAIN && playCutscene == CUT_FINAL)
            {
                lastChurch = AREA_HESTON_CHURCH;
                latestTown = AREA_HESTON;
                scrDrawTextBoxSplit(scrString("train_heston"));
                playCutscene = CUT_NONE;
                scrSaveGame(0);
            }
            else if (area == AREA_AUSTER_TRAIN && playCutscene == CUT_FINAL)
            {
                lastChurch = AREA_AUSTER_CHURCH;
                latestTown = AREA_AUSTER;
                scrDrawTextBoxSplit(scrString("train_auster"));
                playCutscene = CUT_NONE;
                scrSaveGame(0);
            }
            else if (area == AREA_LAWBUCK_TRAIN && playCutscene == CUT_FINAL)
            {
                lastChurch = AREA_LAWBUCK_CHURCH;
                latestTown = AREA_LAWBUCK;
                scrDrawTextBoxSplit(scrString("train_lawbuck"));
                playCutscene = CUT_NONE;
                scrSaveGame(0);
            }
            else if (area == AREA_RIOVALLE_SALOON && playCutscene == CUT_FINAL)
            {
                if (o12__Game.storyAnne < 2)
                {
                    partyCheckFor = scr12_PartyCheckFor(PTYPE_DANCER);
                    
                    if (scr12_PartyCheckForAlive(partyCheckFor))
                        scrDrawTextBoxSplit(scrStringVal("dance_learn_chaha", o12__Game.party[partyCheckFor].name));
                    else if (scr12_PartyCheckForDead(partyCheckFor))
                        scrDrawTextBoxSplit(scrStringVal("dance_learn_chaha", o12__Game.party[abs(partyCheckFor) - 1].name));
                    
                    scr12_SkillAdd("CHACHA", partyCheckFor, true);
                    o12__Game.storyAnne = 2;
                }
                else
                {
                    scrDrawTextBoxSplit(scrString("dance_ends"));
                }
                
                playCutscene = CUT_NONE;
            }
            else if (prevArea == AREA_ELPASAJE_GHOST && area == AREA_WORLDMAP)
            {
                scrDrawTextBoxSplit(scrString("pasaje_ends"));
            }
            
            if (scr12_AreaIsTown(area) && prevArea == AREA_WORLDMAP)
                scrSaveGame(0);
            else if (area == AREA_WORLDMAP && scr12_AreaIsTown(prevArea))
                scrSaveGame(0);
            
            state = 0;
            
            if (allDead && !feather)
            {
                scrSfx(soundRevive, 60);
                
                if (teethTaken == 0)
                    scrDrawTextBoxSplit(scrString("church_revived_no_teeth"));
                else
                    scrDrawTextBoxSplit(scrStringVal("church_revived", teethTaken));
            }
            
            allDead = false;
            feather = false;
            
            for (i = 0; i < numPlayers; i++)
            {
                obj = party[i];
                
                with (obj)
                {
                    drawHalf = false;
                    deltaX = 0;
                    deltaY = 0;
                    moveTimer = 0;
                    moved = false;
                    move_snap(16, 16);
                }
            }
        }
    }
    
    with (o12_Player)
        canCheck = true;
    
    exit;
}
else if (state == GAMESTATE_CUTSCENE_FINISH)
{
    if (!oGame.fadeOut && oGame.sprite_index == sFadeBlack)
    {
        bgmTrig = false;
        
        if (playCutscene == CUT_TRAIN)
        {
            with (o12_cutTrain)
                instance_destroy();
            
            room_restart();
            playCutscene = CUT_FINAL;
        }
        else if (playCutscene == CUT_HORSES)
        {
            with (o12_cutHorses)
                instance_destroy();
            
            with (o12_cutHorsesFront)
                instance_destroy();
            
            with (o12_cutHorsesFour)
                instance_destroy();
            
            playCutscene = CUT_NONE;
        }
        else if (playCutscene == CUT_DANCE)
        {
            with (o12_cutDance)
                instance_destroy();
            
            with (o12_cutDancer1)
                instance_destroy();
            
            with (o12_cutDancer2)
                instance_destroy();
            
            with (o12_cutDancer3)
                instance_destroy();
            
            playCutscene = CUT_FINAL;
        }
        
        state = GAMESTATE_WARP_FINISH;
    }
    
    exit;
}

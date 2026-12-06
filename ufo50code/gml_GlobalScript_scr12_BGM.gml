function scr12_BGM()
{
    var n = 0;
    var _BGM_NONE = n++;
    var _BGM_BATTLE = n++;
    var _BGM_BATTLE_DIALOGUE = n++;
    var _BGM_BATTLE_END = n++;
    var _BGM_CUTSCENE = n++;
    var _BGM_ENDING_CITADEL = n++;
    var _BGM_ENDING_STORY = n++;
    var _BGM_WORLDMAP = n++;
    var _BGM_HORSES = n++;
    var _BGM_TOWN = n++;
    var _BGM_CHURCH = n++;
    var _BGM_SHOP = n++;
    var _BGM_SALOON = n++;
    var _BGM_DUNGEON_A = n++;
    var _BGM_DUNGEON_B = n++;
    var _BGM_DUNGEON_C = n++;
    var _BGM_DUNGEON_D = n++;
    var _BGM_BARREN = n++;
    var _BGM_STRANGE = n++;
    var _BGM_FIRE = n++;
    var _BGM_GHOST = n++;
    var _BGM_TRAIN_ROBBERY = n++;
    var _forceRetrig = false;
    
    if (argument_count > 0)
        _forceRetrig = argument[0];
    
    if (_forceRetrig)
        bgmTrig = false;
    
    if (bgmTrigSuppress)
        return false;
    
    if (bgmRetrigTimer != -1)
        return false;
    
    if (bgmTrig)
        return false;
    
    bgmTrig = true;
    
    if (state == GAMESTATE_ENDING)
    {
        if (substate == 3)
        {
            scrBGM(bgm12_fire);
            currBGM = _BGM_ENDING_CITADEL;
        }
        else if (substate == 7)
        {
            scrBGM(bgm12_town);
            currBGM = _BGM_ENDING_STORY;
        }
        
        return true;
    }
    
    if (state == GAMESTATE_BATTLE && currBGM != _BGM_BATTLE_END)
    {
        if (currBGM != _BGM_BATTLE && currBGM != _BGM_BATTLE_DIALOGUE && currBGM != _BGM_BATTLE_END && currBGM != _BGM_DUNGEON_B)
        {
            if (battleType == 0 || battleType >= 100)
                scrBGM(bgm12_battle);
            else
                scrBGM(bgm00_boss01);
            
            currBGM = _BGM_BATTLE;
        }
        else if (substate >= 1000)
        {
            scrBGM(bgm12_dialogue);
            currBGM = _BGM_BATTLE_DIALOGUE;
        }
        else if (substate == GAMESTATE_BATTLE_VICTORY)
        {
            scrBGM(bgm12_stingWin, false);
            currBGM = _BGM_BATTLE_END;
            
            if (battleType != 12)
                bgmRetrigTimer = 120;
        }
        else if (substate == GAMESTATE_BATTLE_GAMEOVER)
        {
            scrBGM(bgm12_stingLose, false);
            currBGM = _BGM_BATTLE_END;
        }
        
        return true;
    }
    
    var _inCutscene = false;
    
    switch (playCutscene)
    {
        case CUT_TRAIN:
            scrBGM(bgm12_stingTrain, false);
            currBGM = _BGM_CUTSCENE;
            _inCutscene = true;
            bgmTrigSuppress = true;
            return true;
        
        case CUT_DANCE:
            scrBGM(bgm12_stingDance, false);
            currBGM = _BGM_CUTSCENE;
            _inCutscene = true;
            bgmTrigSuppress = true;
            return true;
        
        case CUT_HORSES:
            scrBGM(bgm12_horses);
            currBGM = _BGM_HORSES;
            _inCutscene = true;
            return true;
    }
    
    switch (area)
    {
        case AREA_WORLDMAP:
        case AREA_ROCKYPASS:
        case AREA_MOUNTAINPASS:
        case AREA_FORTJASON:
        case AREA_FORTJASON_HOTEL:
        case AREA_HOTELUP_FORTJASON:
            var _ridingHorses = scr12_RidingHorses(false);
            
            if (!_ridingHorses)
            {
                if (currBGM == _BGM_WORLDMAP)
                    break;
                
                scrBGM(bgm12_overworld);
                currBGM = _BGM_WORLDMAP;
            }
            else
            {
                if (currBGM == _BGM_HORSES)
                    break;
                
                scrBGM(bgm12_horses);
                currBGM = _BGM_HORSES;
            }
            
            break;
        
        case AREA_PLEASANT:
        case AREA_PLEASANT_HOTEL:
        case AREA_HOTELUP_PLEASANT:
        case AREA_PLEASANT_SHERIFF:
        case AREA_SANTONIO:
        case AREA_SANTONIO_HOTEL:
        case AREA_HOTELUP_SANTONIO:
        case AREA_SANTONIO_SHERIFF:
        case AREA_SANTONIO_STABLES:
        case AREA_SANTONIO_TRAIN:
        case AREA_AUSTER:
        case AREA_AUSTER_HOTEL:
        case AREA_HOTELUP_AUSTER:
        case AREA_AUSTER_SHERIFF:
        case AREA_AUSTER_STABLES:
        case AREA_AUSTER_TRAIN:
        case AREA_RIOVALLE:
        case AREA_RIOVALLE_HOTEL:
        case AREA_HOTELUP_RIOVALLE:
        case AREA_LAWBUCK:
        case AREA_LAWBUCK_HOTEL:
        case AREA_HOTELUP_LAWBUCK:
        case AREA_LAWBUCK_SHERIFF:
        case AREA_LAWBUCK_STABLES:
        case AREA_LAWBUCK_TRAIN:
        case AREA_FRANCESCO_OUTSIDE:
        case AREA_FRANCESCO_INSIDE:
            if (currBGM == _BGM_TOWN)
                break;
            
            scrBGM(bgm12_town);
            currBGM = _BGM_TOWN;
            break;
        
        case AREA_PLEASANT_CHURCH:
        case AREA_SANTONIO_CHURCH:
        case AREA_HESTON_CHURCH:
        case AREA_AUSTER_CHURCH:
        case AREA_RIOVALLE_CHURCH:
        case AREA_LAWBUCK_CHURCH:
            if (currBGM == _BGM_CHURCH)
                break;
            
            scrBGM(bgm12_church);
            currBGM = _BGM_CHURCH;
            break;
        
        case AREA_PLEASANT_SHOP:
        case AREA_SANTONIO_SHOP:
        case AREA_AUSTER_SHOP:
        case AREA_FORTJASON_SHOP:
        case AREA_RIOVALLE_SHOP:
        case AREA_LAWBUCK_SHOP:
        case AREA_SANTONIO_GUNS:
        case AREA_LAWBUCK_GUNS:
        case AREA_SANTONIO_BANK:
        case AREA_LAWBUCK_BANK:
            if (currBGM == _BGM_SHOP)
                break;
            
            scrBGM(bgm12_shop);
            currBGM = _BGM_SHOP;
            break;
        
        case AREA_SANTONIO_SALOON:
        case AREA_HESTON_SALOON:
        case AREA_RIOVALLE_SALOON:
        case AREA_LAWBUCK_SALOON:
        case AREA_AGARTHA_SALOON:
        case AREA_CLOUD9_INSIDE:
        case AREA_MOUNTAINMINE_1:
            if (currBGM == _BGM_SALOON)
                break;
            
            scrBGM(bgm12_saloon);
            currBGM = _BGM_SALOON;
            break;
        
        case AREA_SINKHOLE_1:
        case AREA_SINKHOLE_2:
        case AREA_WESTMINE:
        case AREA_MOUNTAINMINE_2:
        case AREA_DEATHHEADMINE:
        case AREA_SERPENTSPATH_1:
        case AREA_SERPENTSPATH_2:
            if (currBGM == _BGM_DUNGEON_A)
                break;
            
            scrBGM(bgm12_dungeon01);
            currBGM = _BGM_DUNGEON_A;
            break;
        
        case AREA_CACTUS_INSIDE_ELIXIR:
        case AREA_SPIRITREALM:
        case AREA_MESCALITO:
            if (currBGM == _BGM_DUNGEON_B)
                break;
            
            scrBGM(bgm12_dungeon02);
            currBGM = _BGM_DUNGEON_B;
            break;
        
        case AREA_ANGELINA_INSIDE:
        case AREA_ANGELINA_OUTSIDE:
        case AREA_ANGELINA_BASEMENT:
        case AREA_AGARTHA:
        case AREA_AGARTHA_HOTEL:
        case AREA_HOTELUP_AGARTHA:
        case AREA_AGARTHA_SHOP:
        case AREA_AGARTHA_GUNS:
        case AREA_BLACKPRISON_1:
        case AREA_BLACKPRISON_2:
        case AREA_BLACKTOWER_1:
        case AREA_BLACKTOWER_2:
        case AREA_BLACKTOWER_3:
        case AREA_BLACKTOWER_4:
            if (currBGM == _BGM_DUNGEON_C)
                break;
            
            scrBGM(bgm12_dungeon03);
            currBGM = _BGM_DUNGEON_C;
            break;
        
        case AREA_BLACKCITADEL_1:
        case AREA_BLACKCITADEL_2:
            if (currBGM == _BGM_DUNGEON_D)
                break;
            
            scrBGM(bgm12_dungeon04);
            currBGM = _BGM_DUNGEON_D;
            break;
        
        case AREA_ELPASAJE:
        case AREA_SOUTHMISSION_OUTSIDE:
        case AREA_EASTBRIDGE_BROKEN:
        case AREA_EASTBRIDGE_FIXED:
        case AREA_ISLANDHOUSE_OUTSIDE:
        case AREA_ISLANDHOUSE_INSIDE:
        case AREA_CLOUD9_OUTSIDE:
        case AREA_LOGANS_OUTSIDE:
        case AREA_GUNSMITH:
        case AREA_CACTUSPATCH:
        case AREA_BLACKCITADEL_3:
            if (currBGM == _BGM_BARREN)
                break;
            
            scrBGM(bgm12_desert);
            currBGM = _BGM_BARREN;
            break;
        
        case AREA_CACTUS_OUTSIDE:
        case AREA_CACTUS_INSIDE:
            if (currBGM == _BGM_STRANGE)
                break;
            
            scrBGM(bgm12_strange);
            currBGM = _BGM_STRANGE;
            break;
        
        case AREA_PLEASANT_SALOON:
            if (currBGM == _BGM_FIRE)
                break;
            
            scrBGM(bgm12_fire);
            currBGM = _BGM_FIRE;
            break;
        
        case AREA_ELPASAJE_GHOST:
        case AREA_ELPASAJE_HOTELGHOST:
        case AREA_HOTELUP_ELPASAJE:
            if (currBGM == _BGM_GHOST)
                break;
            
            scrBGM(bgm12_ghost);
            currBGM = _BGM_GHOST;
            break;
        
        case AREA_HESTON:
        case AREA_HESTON_HOTEL:
        case AREA_HOTELUP_HESTON:
        case AREA_HESTON_SHERIFF:
        case AREA_HESTON_TRAIN:
        case AREA_HESTON_SHOP:
        case AREA_HESTON_GUNS:
            if (storyHornHead < 2)
            {
                if (currBGM == _BGM_DUNGEON_C)
                    break;
                
                scrBGM(bgm12_dungeon03);
                currBGM = _BGM_DUNGEON_C;
            }
            else if (area == AREA_HESTON_SHOP || area == AREA_HESTON_GUNS)
            {
                if (currBGM == _BGM_SHOP)
                    break;
                
                scrBGM(bgm12_shop);
                currBGM = _BGM_SHOP;
            }
            else
            {
                if (currBGM == _BGM_TOWN)
                    break;
                
                scrBGM(bgm12_town);
                currBGM = _BGM_TOWN;
            }
            
            break;
        
        case AREA_AUSTER_ROBBERY:
            if (currBGM == _BGM_TRAIN_ROBBERY)
                break;
            
            scrBGM(bgm12_train);
            currBGM = _BGM_TRAIN_ROBBERY;
            break;
    }
}

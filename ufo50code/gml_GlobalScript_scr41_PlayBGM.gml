function scr41_PlayBGM()
{
    if (!verify(o41_Game))
        exit;
    
    var _bgmPlay = -4;
    
    switch (global.mmLevel)
    {
        case LEVEL_REGULAR:
            if (timeReversed)
                _bgmPlay = -4;
            else if (room == rm41_Regular)
                _bgmPlay = bgm41_storeroom;
            else
                _bgmPlay = bgm41_party;
            
            break;
        
        case LEVEL_SMALL:
            if (room == rm41_Small)
            {
                _bgmPlay = bgm41_smallOverworld;
            }
            else if (room == rm41_BookInterior)
            {
                _bgmPlay = bgm41_book;
            }
            else if (room == rm41_Book2Interior)
            {
                _bgmPlay = bgm41_book;
            }
            else if (room == rm41_SmallBase)
            {
                _bgmPlay = bgm41_doorknob;
            }
            else if (room == rm41_SmallDoorknob)
            {
                if (eventTracker[EVENT_FIGHT_GEARFACE] && !eventTracker[EVENT_BEAT_GEARFACE])
                    _bgmPlay = bgm41_boss;
                else
                    _bgmPlay = bgm41_doorknob;
            }
            else if (room == rm41_SmallClock)
            {
                _bgmPlay = bgm41_clock;
            }
            else if (room == rm41_SmallFlowerPot)
            {
                _bgmPlay = -4;
            }
            else if (room == rm41_SmallPiggyBank)
            {
                _bgmPlay = bgm41_piggybank;
            }
            else if (room == rm41_SmallDustVillage)
            {
                if (!eventTracker[EVENT_KING_EXPAND])
                    _bgmPlay = bgm41_dust;
                else
                    _bgmPlay = bgm41_antnest;
            }
            else if (room == rm41_AntNest)
            {
                _bgmPlay = bgm41_antnest;
            }
            else if (room == rm41_SmallTrain)
            {
                _bgmPlay = bgm41_train;
            }
            else if (room == rm41_Boardgame)
            {
                _bgmPlay = bgm41_wargame;
            }
            else if (room == rm41_SmallHouse)
            {
                _bgmPlay = bgm41_smallhouse;
            }
            else if (room == rm41_SmallHouse2)
            {
                _bgmPlay = bgm41_smallhouse;
            }
            else
            {
                _bgmPlay = bgm41_smallBack;
            }
            
            break;
        
        case LEVEL_MICRO:
            if (shrinkBGM < 0)
                break;
            
            if (room == rm41_MicroGearHead || room == rm41_MicroGearHeadInt)
                _bgmPlay = bgm41_microGearface;
            else if (microInterior && shrinkBGM != bgm41_microTown && shrinkBGM != bgm41_microOutpost)
                _bgmPlay = bgm41_microBack;
            else
                _bgmPlay = shrinkBGM;
            
            break;
    }
    
    if (timeStop)
        _bgmPlay = bgm41_timefreeze;
    
    if (_bgmPlay != -4)
        scrBGM(_bgmPlay);
}

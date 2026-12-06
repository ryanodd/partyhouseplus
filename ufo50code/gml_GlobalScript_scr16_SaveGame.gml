function scr16_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o16_Mas)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 0)
    {
        with (o16_Mas)
        {
            event_user(EVENT_CALCULATE_PROGRESS);
            
            for (var i = 0; i <= 30; i++)
            {
                scrWriteReal("lvClear" + string(i), global.g16_lvClear[i]);
                scrWriteReal("lvTime" + string(i), global.g16_lvTime[i]);
            }
            
            scrWriteReal("bossClear", global.g16_bossClear);
            
            if (global.g16_tankCurr > 4)
                global.g16_tankCurr = global.g16_tankPrev;
            
            scrWriteReal("tankSelected", global.g16_tankCurr);
            var levelPoints = LEVEL_CLEAR_COUNT + COFFEE_CLEAR_COUNT;
            
            if (global.g16_bossClear != UnknownEnum.Value_0)
                levelPoints += 10;
            
            if (global.g16_bossClear == UnknownEnum.Value_3)
                levelPoints += 10;
            
            var percent = floor(100 * (levelPoints / TOTAL_LEVEL_POINTS));
            scrSetRecord(false, percent);
            scrSetRecord(true, percent);
            var totalLevelTime = 0;
            
            for (var i = 0; i <= 30; i++)
            {
                if (global.g16_lvTime[i] != -1)
                    totalLevelTime += global.g16_lvTime[i];
            }
            
            var timerHour = floor(totalLevelTime / 60 / 60 / 60);
            timerHour = string_format(timerHour, 2, 0);
            timerHour = string_replace_all(timerHour, " ", "0");
            var timerMin = floor(totalLevelTime / 60 / 60) % 60;
            timerMin = string_format(timerMin, 2, 0);
            timerMin = string_replace_all(timerMin, " ", "0");
            var timerSec = floor(totalLevelTime / 60) % 60;
            timerSec = string_format(timerSec, 2, 0);
            timerSec = string_replace_all(timerSec, " ", "0");
            scrSetDetail(1, timerHour + ":" + timerMin + ":" + timerSec);
            return true;
        }
    }
    else if (arg0 == 1)
    {
        with (o16_Mas)
        {
            for (var i = 0; i < 31; i++)
            {
                global.g16_lvClear[i] = scrReadReal("lvClear" + string(i), UnknownEnum.Value_0);
                global.g16_lvTime[i] = scrReadReal("lvTime" + string(i), -1);
            }
            
            global.g16_bossClear = scrReadReal("bossClear", UnknownEnum.Value_0);
            global.g16_tankCurr = scrReadReal("tankSelected", 0);
            saveExists = scrReadSaveStatus();
        }
    }
    
    return false;
}

enum UnknownEnum
{
    Value_0,
    Value_3 = 3
}

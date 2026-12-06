function scr32_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o32_Mas)
        {
            if ((dayNumber + 1) > daysBest)
            {
                daysBest = dayNumber + 1;
                scrWriteReal("daysBest", daysBest);
            }
            
            if (onionsTotal > onionsBest)
            {
                onionsBest = onionsTotal;
                scrWriteReal("onionsBest", onionsBest);
            }
            
            for (var i = 0; i < 7; i++)
            {
                if (onionsDelivered[i] > oneDayBest)
                    oneDayBest = onionsDelivered[i];
                
                scrWriteReal("oneDayBest", oneDayBest);
            }
            
            scrWriteReal("event0", event0);
            scrWriteReal("event1", event1);
            scrWriteReal("event2", event2);
            scrWriteReal("event3", event3);
            scrWriteReal("event4", event4);
            scrWriteReal("event5", event5);
            scrWriteReal("event6", event6);
            var deadliestEvent = 0;
            var highestDeathCount = 0;
            
            for (var i = 0; i < 7; i++)
            {
                if (event1 >= highestDeathCount)
                {
                    deadliestEvent = 1;
                    highestDeathCount = event1;
                }
                
                if (event2 >= highestDeathCount)
                {
                    deadliestEvent = 2;
                    highestDeathCount = event2;
                }
                
                if (event3 >= highestDeathCount)
                {
                    deadliestEvent = 3;
                    highestDeathCount = event3;
                }
                
                if (event4 >= highestDeathCount)
                {
                    deadliestEvent = 4;
                    highestDeathCount = event4;
                }
                
                if (event5 >= highestDeathCount)
                {
                    deadliestEvent = 5;
                    highestDeathCount = event5;
                }
                
                if (event6 >= highestDeathCount)
                {
                    deadliestEvent = 6;
                    highestDeathCount = event6;
                }
            }
            
            scrSetRecord(false, daysBest);
            scrSetRecord(true, onionsBest);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            scrSetDetail(1, oneDayBest);
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o32_Mas)
        {
            daysBest = scrReadReal("daysBest", 0);
            onionsBest = scrReadReal("onionsBest", 0);
            oneDayBest = scrReadReal("oneDayBest", 0);
            event0 = scrReadReal("event0", 0);
            event1 = scrReadReal("event1", 0);
            event2 = scrReadReal("event2", 0);
            event3 = scrReadReal("event3", 0);
            event4 = scrReadReal("event4", 0);
            event5 = scrReadReal("event5", 0);
            event6 = scrReadReal("event6", 0);
            return false;
        }
    }
    
    return false;
}

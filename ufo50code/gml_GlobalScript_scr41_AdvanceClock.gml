function scr41_AdvanceClock(arg0)
{
    with (o41_Game)
    {
        clockSec += arg0;
        
        while (clockSec > 59)
        {
            clockSec -= 60;
            clockMin++;
            
            if (clockMin > 59)
            {
                clockMin -= 60;
                clockHour++;
                
                if (clockHour > 23)
                {
                    clockHour = 23;
                    clockMin = 59;
                    clockSec = 59;
                }
            }
        }
    }
}

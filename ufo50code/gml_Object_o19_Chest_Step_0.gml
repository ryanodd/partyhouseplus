if (state == -1)
{
    if (global.g19_chestOpen[num])
    {
        state = 10;
        image_index = 1;
        visible = true;
    }
    else
    {
        state = 0;
    }
}

if (state == 1)
{
    global.g19_chestOpen[num] = true;
    
    if (num == 50)
        scrWin(global.GARDEN_WIN);
    
    if (instance_exists(o19_Mas))
    {
        if (o19_Mas.swimState == 0)
        {
            switch (type[num])
            {
                case "ITEM":
                    if (instance_exists(oPlayer))
                    {
                        global.g19_pearlCount++;
                        global.g19_pearlContent[global.g19_pearlCount] = value[num];
                        
                        if (global.g19_pearlCount == 1)
                        {
                            with (oPlayer)
                            {
                                for (var i = 0; i <= 40; i++)
                                {
                                    xPearl[i] = x;
                                    yPearl[i] = y;
                                }
                            }
                        }
                    }
                    
                    break;
                
                case "CASH":
                    global.g19_cash += value[num];
                    global.g19_cash = min(9999, global.g19_cash);
                    break;
                
                case "RELIC":
                    global.g19_relicStock[value[num]]++;
                    global.g19_relicStock[value[num]] = min(9, global.g19_relicStock[value[num]]);
                    break;
            }
            
            visible = true;
            image_index = 1;
            state = 10;
        }
    }
}

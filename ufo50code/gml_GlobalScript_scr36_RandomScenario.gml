function scr36_RandomScenario(arg0)
{
    if (global.cheatID != 1 && !retryScenario)
        randSeed = scrIRandomRange(0, 999999);
    
    rng_seed(randSeed);
    ds_list_clear(arg0);
    var numRegChars = 11;
    var numPrestigeChars = 13 - numRegChars;
    
    for (var i = 0; i < numRegChars; i++)
    {
        var randChar;
        
        do
        {
            randChar = scrIRandomRange(CHAR_START, CHAR_END);
            
            for (var j = 0; j < ds_list_size(arg0); j++)
            {
                if (ds_list_find_value(arg0, j).type == randChar)
                    randChar = -1;
            }
        }
        until (randChar != -1);
        
        ds_list_add(arg0, scr36_CreateCard(randChar));
    }
    
    for (var i = 0; i < numPrestigeChars; i++)
    {
        var randChar;
        
        do
        {
            randChar = scrIRandomRange(CHAR_PRESTIGE_START, CHAR_PRESTIGE_END);
            
            for (var j = 0; j < ds_list_size(arg0); j++)
            {
                if (ds_list_find_value(arg0, j).type == randChar)
                    randChar = -1;
            }
        }
        until (randChar != -1);
        
        ds_list_add(arg0, scr36_CreateCard(randChar));
    }
    
    scr36_SortCharacters(arg0);
    scrRandomize(0);
    return true;
}

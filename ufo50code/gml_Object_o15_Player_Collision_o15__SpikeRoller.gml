if (!dead)
{
    muteBGM();
    scrSfx(sfx_die01, 85);
    stunned = false;
    blinkToggle = false;
    dead = true;
    y = other.y;
    depth = other.depth - 1;
    hspd = 0;
    vspd = 0;
    o15_Game.state = -99;
    o15_Game.alarm[0] = 10;
    
    if (o15_Game.currHighFloor > o15_Game.highFloor)
        o15_Game.newHighFloor = true;
    
    with (o15_Game)
    {
        var _save = false;
        
        if (currHighPoint > highPoint)
            _save = true;
        
        if (currHighFloor > highFloor)
            _save = true;
        
        if (moneyCollected > mostMoneyCollected)
            _save = true;
        
        if (!_save)
        {
            var totalItemsEverBought = 0;
            
            for (var i = 0; i < NUM_UNIQUE_ITEMS; i++)
            {
                if (itemsEverBought[i])
                    totalItemsEverBought++;
            }
            
            if (level > 1 && totalItemsEverBought < NUM_UNIQUE_ITEMS)
                _save = true;
        }
        
        if (!_save)
        {
            var totalKeys = 0;
            
            if (key1)
                totalKeys += 1;
            
            if (key2)
                totalKeys += 1;
            
            if (key3)
                totalKeys += 1;
            
            if (totalKeys > mostKeysCollected)
                _save = true;
        }
        
        if (_save)
            scrSaveGame(0);
    }
}

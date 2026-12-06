if (subState == 0)
{
    subState = 1;
    sSelectorY = 0;
}

if (pressUp || pressDown)
{
    mute(soundInactive);
    mute(soundSelectB);
    scrSfx(soundNaviA, 20);
}

if (pressUp)
    sSelectorY--;

if (pressDown)
    sSelectorY++;

if (sSelectorY < 0)
    sSelectorY = STORE_TOTAL_CARDS - 1;

if (sSelectorY > (STORE_TOTAL_CARDS - 1))
    sSelectorY = 0;

if (fire2pressed)
{
    var cost = store[sSelectorY].cost;
    
    if (treasure[cp] >= cost)
    {
        mute(soundInactive);
        scrSfx(soundPurchase, 60);
        
        with (deck[cp][selectorX[cp]])
            instance_destroy();
        
        deck[cp][selectorX[cp]] = scr20_CreateCard(store[sSelectorY].name);
        treasure[cp] -= cost;
        futureState = STATE_CARD_SELECT;
        
        if (global.cheatID != 5)
        {
            var levelOfCard = store[sSelectorY].level;
            var oldName = store[sSelectorY].name;
            var newCard = -4;
            
            do
            {
                if (instance_exists(newCard))
                    instance_destroy(newCard);
                
                if (global.cheatID == 1)
                    newCard = scr20_CreateRandomCard(-1, numPlayers);
                else
                    newCard = scr20_CreateRandomCard(levelOfCard, numPlayers);
            }
            until (!scr20_CardInStore(newCard.name));
            
            if (instance_exists(store[sSelectorY]))
                instance_destroy(store[sSelectorY]);
            
            store[sSelectorY] = newCard;
        }
        
        sSelectorY = -1;
        exit;
    }
    else
    {
        scrSfx(soundInactive, 60);
    }
}

if (fire1pressed)
{
    scrSfx(soundDeselect, 60);
    futureState = STATE_CARD_SELECT;
    exit;
}

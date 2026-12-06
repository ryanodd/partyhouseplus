function scr48_InitVariables()
{
    state = STATE_LEVEL_GEN;
    prevState = state;
    futureState = state;
    subState = 0;
    stateTimer = 0;
    
    for (var i = 0; i < NUM_RESOURCES; i++)
    {
        resources[i] = 0;
        resBlink[i] = 0;
        resDelta[i] = 0;
    }
    
    for (var i = 0; i < NUM_ITEMS_CARRY; i++)
        item[i] = -1;
    
    translateOn = false;
    bootsOn = false;
    parts = 0;
    foundAllParts = false;
    endState = false;
    boughtMapPart = false;
    hp = 3;
    hpMax = 3;
    pX = 0;
    pY = 0;
    timer = 0;
    resTimer = 0;
    flicker8 = false;
    flashTimer = 0;
    itemSwitchTimer = 0;
    openMessage = false;
    speaker = -4;
    debugOn = false;
    visited = false;
    visitedRecent = false;
    itemsAssigned = false;
    gateItems = false;
    dungeonItems = false;
    resRarity = false;
    rarityRes = false;
    itemLimited = false;
    itemAmmo = false;
    enemyTypes = false;
    friendTypes = false;
    atoms = false;
    resourcesAssigned = false;
    resYouCanTradeFor = false;
    themeTypes = false;
    theme = array_create(0);
    messagesAssigned = false;
}

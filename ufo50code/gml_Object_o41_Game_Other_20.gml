if (subState == 0)
{
    subState = 1;
    
    with (o41_Mini)
    {
        controller = 0;
        scrInputClear();
        deltaX = 0;
        hurtTimer = 0;
    }
    
    scr41_Freeze();
    blackScreen = false;
    screenShake = false;
    scrMessageSet("");
    inventoryX = 0;
    
    while (!global.mmUpgrades[inventoryX])
        inventoryX++;
}

if (subState == 1)
{
    var oldInventoryX = inventoryX;
    
    if (pressLeft)
    {
        do
        {
            inventoryX--;
            
            if (inventoryX < 0)
                inventoryX = UP_NUM_VISIBLE_UPGRADES - 1;
        }
        until (global.mmUpgrades[inventoryX]);
    }
    
    if (pressRight)
    {
        do
        {
            inventoryX++;
            
            if (inventoryX >= UP_NUM_VISIBLE_UPGRADES)
                inventoryX = 0;
        }
        until (global.mmUpgrades[inventoryX]);
    }
    
    if (inventoryX != oldInventoryX)
        scrSfx(soundMenuInvNavi, 40);
    
    if (fire1pressed || fire2pressed || pressDown)
    {
        subState = 3;
        exit;
    }
}

if (subState == 3)
{
    scr41_Unfreeze();
    
    with (o41_Mini)
    {
        controller = 1;
        scrInputClear();
        skipInputFrame = 12;
    }
    
    futureState = STATE_PLAY;
    exit;
}

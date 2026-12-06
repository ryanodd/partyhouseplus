for (var i = 0; i < NUM_ITEMS; i++)
    itemsFound[i] = false;

for (var i = 0; i < NUM_ITEMS; i++)
    energyFound = 0;

for (var res = 0; res < NUM_RESOURCES; res++)
    resRarity[res] = -1;

for (var rarity = 0; rarity < NUM_RARITIES; rarity++)
    rarityRes[rarity] = -1;

for (var res = 0; res < NUM_RESOURCES; res++)
{
    var rarity = scrIRandomRange(0, NUM_RARITIES - 1);
    var redundant;
    
    do
    {
        rarity = scr48_PlusWrap(rarity, NUM_RARITIES - 1);
        redundant = false;
        var prev = res - 1;
        
        while (prev >= 0)
        {
            if (resRarity[prev] == rarity)
                redundant = true;
            
            prev--;
        }
    }
    until (!redundant);
    
    resRarity[res] = rarity;
    rarityRes[rarity] = res;
}

for (var i = 0; i < NUM_ITEMS; i++)
{
    if (i == ITEM_PULSE_DEVICE)
        itemLimited[i] = true;
    else if (i == ITEM_BAIT)
        itemLimited[i] = true;
    else if (i == ITEM_BOMB)
        itemLimited[i] = true;
    else
        itemLimited[i] = false;
}

for (var i = 0; i < NUM_ITEMS; i++)
    itemAmmo[i] = -1;

for (var i = 0; i < NUM_ITEMS; i++)
{
    if (itemLimited[i])
    {
        var res = scrIRandomRange(0, NUM_RESOURCES - 1);
        var redundant;
        
        do
        {
            res = scr48_PlusWrap(res, NUM_RESOURCES - 1);
            redundant = false;
            var prev = i - 1;
            
            while (prev >= 0)
            {
                if (itemAmmo[prev] == res)
                    redundant = true;
                
                prev--;
            }
        }
        until (!redundant && resRarity[res] != COMMON);
        
        itemAmmo[i] = res;
    }
}

var extraRarePoweredItem;

for (var i = 0; i < NUM_ITEMS; i++)
{
    var res = itemAmmo[i];
    
    if (res != -1)
    {
        if (resRarity[res] == EXTRA_RARE)
            extraRarePoweredItem = i;
    }
}

for (var i = 0; i < NUM_ITEMS; i++)
    itemsAssigned[i] = false;

itemGated = scrIRandomRange(0, NUM_ITEMS - 1);
itemsAssigned[itemGated] = true;

for (gate = 0; gate < NUM_GATES; gate++)
{
    var i = scrIRandomRange(0, NUM_ITEMS - 1);
    
    do
        i = scr48_PlusWrap(i, NUM_ITEMS - 1);
    until (!itemsAssigned[i] && i != ITEM_TRANSLATOR && (gate != GATE_TO_DUNGEON || i != ITEM_BOOMERANG) && (gate != GATE_TO_RESOURCES || i != extraRarePoweredItem));
    
    gateItems[gate] = i;
    itemsAssigned[i] = true;
}

var gate = scrIRandomRange(0, NUM_GATES - 1);

do
    gate = scr48_PlusWrap(gate, NUM_GATES - 1);
until (gateItems[gate] == ITEM_SHRINK_RAY || gateItems[gate] == ITEM_PULSE_DEVICE || gateItems[gate] == ITEM_BOOMERANG || gateItems[gate] == ITEM_NAIL_GUN || gateItems[gate] == ITEM_BOMB);

obscureKey = gateItems[gate];

for (var dun = 0; dun < 2; dun++)
{
    var i = scrIRandomRange(0, NUM_ITEMS - 1);
    
    do
        i = scr48_PlusWrap(i, NUM_ITEMS - 1);
    until (!itemsAssigned[i] && i != ITEM_TRANSLATOR);
    
    dungeonItems[dun] = i;
    itemsAssigned[i] = true;
}

if (itemGated != ITEM_TRANSLATOR)
    dungeonItems[scrChoose(0, 1)] = itemGated;

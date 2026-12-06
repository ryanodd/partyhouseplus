for (var i = 0; i < ATOM_COLS; i++)
{
    for (var j = 0; j < ATOM_ROWS; j++)
        atoms[i][j] = -4;
}

var cols = scrChoose(4, 5, 6, 7);
var rows;

if (cols == 4)
    rows = 7;

if (cols == 5)
    rows = 6;

if (cols == 6)
    rows = 5;

if (cols == 7)
    rows = 4;

OVERWORLD_END_COL = (OVERWORLD_START_COL + cols) - 1;
OVERWORLD_END_ROW = (OVERWORLD_START_ROW + rows) - 1;

for (var i = OVERWORLD_START_COL; i <= OVERWORLD_END_COL; i++)
{
    for (var j = OVERWORLD_START_ROW; j <= OVERWORLD_END_ROW; j++)
        atoms[i][j] = scr48_GenerateFillerAtom();
}

var numHoles = (rows * cols) - NUM_OVERWORLD_ATOMS;

repeat (numHoles)
{
    var reps = 0;
    var holeNear;
    
    do
    {
        scr48_RandomOverworldAtom();
        holeNear = false;
        
        for (var dir = 0; dir <= 315; dir += 45)
        {
            var atomNear = atoms[round(h + dcos(dir))][round(k - dsin(dir))];
            
            if (verify(atomNear))
            {
                if (atomNear.hole)
                    holeNear = true;
            }
        }
        
        if (atoms[h][k].hole)
            holeNear = true;
        
        reps++;
        
        if (reps >= 999)
        {
            futureState = STATE_GAME_OVER;
            exit;
        }
    }
    until (!holeNear);
    
    atoms[h][k].hole = true;
}

for (var i = 0; i < NUM_ITEMS; i++)
{
    if (i != itemGated)
    {
        scr48_RandomOverworldAtom();
        
        do
            scr48_NextOverworldAtom();
        until (atoms[h][k].itemType == -1 && atoms[h][k].hole == false);
        
        atoms[h][k].itemType = i;
    }
}

repeat (NUM_HEALTH_UPGRADES)
{
    scr48_RandomOverworldAtom();
    
    do
        scr48_NextOverworldAtom();
    until (atoms[h][k].itemType == -1 && atoms[h][k].hasHealthUpgrade == false && atoms[h][k].hole == false);
    
    atoms[h][k].hasHealthUpgrade = true;
}

var e = 0;

repeat (NUM_ENEMY_ATOMS)
{
    scr48_RandomOverworldAtom();
    
    do
        scr48_NextOverworldAtom();
    until (atoms[h][k].enemyType == -1 && atoms[h][k].hole == false);
    
    saveItemType = atoms[h][k].itemType;
    saveHasHealthUpgrade = atoms[h][k].hasHealthUpgrade;
    
    with (atoms[h][k])
        instance_destroy();
    
    atoms[h][k] = scr48_GenerateEnemyAtom();
    atoms[h][k].itemType = saveItemType;
    atoms[h][k].hasHealthUpgrade = saveHasHealthUpgrade;
    atoms[h][k].enemyType = e;
    e++;
    
    if (e >= NUM_ENEMIES)
        e = 0;
}

scr48_RandomOverworldAtom();

do
    scr48_NextOverworldAtom();
until (atoms[h][k].itemType == -1 && atoms[h][k].hasHealthUpgrade == false && atoms[h][k].enemyType == -1 && atoms[h][k].hole == false);

pX = h;
pY = k;

with (atoms[h][k])
    instance_destroy();

atoms[h][k] = scr48_GenerateStartAtom();

for (res = 0; res < NUM_RESOURCES; res++)
{
    resourcesAssigned[res] = false;
    resYouCanTradeFor[res] = false;
}

scr48_RandomOverworldAtom();

do
    scr48_NextOverworldAtom();
until (atoms[h][k].enemyType == -1 && atoms[h][k].startRoom == false && atoms[h][k].hole == false);

var saveItemType = atoms[h][k].itemType;
var saveHasHealthUpgrade = atoms[h][k].hasHealthUpgrade;

if (instance_exists(atoms[h][k]))
    instance_destroy(atoms[h][k]);

var species = scrIRandomRange(0, NUM_FRIENDLIES - 1);
var rarity = scrChoose(UNCOMMON, RARE, EXTRA_RARE);
var res = rarityRes[rarity];
resourcesAssigned[res] = true;
atoms[h][k] = scr48_GenerateFriendlyAtom(FRIENDLY_MERCHANT, species, res, ITEM_MAP, -1);
atoms[h][k].itemType = saveItemType;
atoms[h][k].hasHealthUpgrade = saveHasHealthUpgrade;

repeat (NUM_ITEMS_SOLD)
{
    scr48_RandomOverworldAtom();
    
    do
        scr48_NextOverworldAtom();
    until (atoms[h][k].itemType != -1 && atoms[h][k].friendlyRole == -1 && atoms[h][k].startRoom == false && atoms[h][k].hole == false);
    
    saveItemType = atoms[h][k].itemType;
    saveHasHealthUpgrade = atoms[h][k].hasHealthUpgrade;
    
    if (instance_exists(atoms[h][k]))
        instance_destroy(atoms[h][k]);
    
    species = scr48_PlusWrap(species, NUM_FRIENDLIES - 1);
    
    if (friendlyTypes[species].language == LANG_ALIEN && saveItemType == ITEM_TRANSLATOR)
        species = scr48_PlusWrap(species, NUM_FRIENDLIES - 1);
    
    res = scrIRandomRange(0, NUM_RESOURCES - 1);
    
    do
        res = scr48_PlusWrap(res, NUM_RESOURCES - 1);
    until (!resourcesAssigned[res] && (resRarity[res] != EXTRA_RARE || saveItemType != gateItems[GATE_TO_RESOURCES]));
    
    resourcesAssigned[res] = true;
    atoms[h][k] = scr48_GenerateFriendlyAtom(FRIENDLY_MERCHANT, species, res, saveItemType, -1);
    atoms[h][k].itemType = -1;
    atoms[h][k].hasHealthUpgrade = saveHasHealthUpgrade;
}

scr48_RandomOverworldAtom();

do
    scr48_NextOverworldAtom();
until (atoms[h][k].enemyType == -1 && atoms[h][k].friendlyRole == -1 && atoms[h][k].startRoom == false && atoms[h][k].hole == false);

saveItemType = atoms[h][k].itemType;
saveHasHealthUpgrade = atoms[h][k].hasHealthUpgrade;

with (atoms[h][k])
    instance_destroy();

species = scr48_PlusWrap(species, NUM_FRIENDLIES - 1);
res = scrIRandomRange(0, NUM_RESOURCES - 1);

do
    res = scr48_PlusWrap(res, NUM_RESOURCES - 1);
until (!resourcesAssigned[res]);

resourcesAssigned[res] = true;
var getRes = scrIRandomRange(0, NUM_RESOURCES - 1);

do
    getRes = scrPlusWrap(getRes, NUM_RESOURCES - 1);
until (getRes != res);

resYouCanTradeFor[getRes] = true;
atoms[h][k] = scr48_GenerateFriendlyAtom(FRIENDLY_TRADER, species, res, -1, getRes);
atoms[h][k].itemType = saveItemType;
atoms[h][k].hasHealthUpgrade = saveHasHealthUpgrade;

for (res = 0; res < NUM_RESOURCES; res++)
    resourcesAssigned[res] = false;

repeat (NUM_ADDITIONAL_TRADERS)
{
    scr48_RandomOverworldAtom();
    
    do
        scr48_NextOverworldAtom();
    until (atoms[h][k].enemyType == -1 && atoms[h][k].friendlyRole == -1 && atoms[h][k].startRoom == false && atoms[h][k].hole == false);
    
    saveItemType = atoms[h][k].itemType;
    saveHasHealthUpgrade = atoms[h][k].hasHealthUpgrade;
    
    if (instance_exists(atoms[h][k]))
        instance_destroy(atoms[h][k]);
    
    species = scr48_PlusWrap(species, NUM_FRIENDLIES - 1);
    res = scrIRandomRange(0, NUM_RESOURCES - 1);
    
    do
        res = scr48_PlusWrap(res, NUM_RESOURCES - 1);
    until (!resourcesAssigned[res]);
    
    resourcesAssigned[res] = true;
    getRes = scrIRandomRange(0, NUM_RESOURCES - 1);
    
    do
        getRes = scrPlusWrap(getRes, NUM_RESOURCES - 1);
    until (getRes != res && !resYouCanTradeFor[getRes]);
    
    resYouCanTradeFor[getRes] = true;
    atoms[h][k] = scr48_GenerateFriendlyAtom(FRIENDLY_TRADER, species, res, -1, getRes);
    atoms[h][k].itemType = saveItemType;
    atoms[h][k].hasHealthUpgrade = saveHasHealthUpgrade;
}

clueActive = false;
clueMessage = "";
obscureH = -1;
obscureK = -1;
clueLanguage = -1;

for (var gate = 0; gate < NUM_GATES; gate++)
{
    scr48_RandomOverworldAtom();
    var nextToOtherGate, gateLocation;
    
    do
    {
        scr48_NextOverworldAtom();
        gateLocation = scrChoose(GATE_MIDDLE, GATE_EAST, GATE_NORTH, GATE_WEST, GATE_SOUTH);
        
        if (gateLocation == GATE_MIDDLE)
        {
        }
        
        if (gateLocation == GATE_EAST)
            h = OVERWORLD_END_COL;
        
        if (gateLocation == GATE_NORTH)
            k = OVERWORLD_START_ROW;
        
        if (gateLocation == GATE_WEST)
            h = OVERWORLD_START_COL;
        
        if (gateLocation == GATE_SOUTH)
            k = OVERWORLD_END_ROW;
        
        nextToOtherGate = false;
        
        if (gateLocation == GATE_EAST || gateLocation == GATE_WEST)
        {
            if (verify(atoms[h][k - 1]))
            {
                if (atoms[h][k - 1].gateType != -1)
                    nextToOtherGate = true;
            }
            
            if (verify(atoms[h][k + 1]))
            {
                if (atoms[h][k + 1].gateType != -1)
                    nextToOtherGate = true;
            }
        }
        
        if (gateLocation == GATE_NORTH || gateLocation == GATE_SOUTH)
        {
            if (verify(atoms[h - 1][k]))
            {
                if (atoms[h - 1][k].gateType != -1)
                    nextToOtherGate = true;
            }
            
            if (verify(atoms[h + 1][k]))
            {
                if (atoms[h + 1][k].gateType != -1)
                    nextToOtherGate = true;
            }
        }
    }
    until (atoms[h][k].friendlyRole == -1 && atoms[h][k].startRoom == false && atoms[h][k].gateType == -1 && atoms[h][k].hole == false && !nextToOtherGate);
    
    saveItemType = atoms[h][k].itemType;
    saveHasHealthUpgrade = atoms[h][k].hasHealthUpgrade;
    
    if (instance_exists(atoms[h][k]))
        instance_destroy(atoms[h][k]);
    
    var obscure;
    
    if (gateItems[gate] == obscureKey && gateLocation != GATE_MIDDLE)
    {
        clueActive = true;
        obscureH = h;
        obscureK = k;
        obscure = true;
    }
    else
    {
        obscure = false;
    }
    
    atoms[h][k] = scr48_GenerateGatedAtom(gateItems[gate], gateLocation, gate, obscure);
    atoms[h][k].itemType = saveItemType;
    atoms[h][k].hasHealthUpgrade = saveHasHealthUpgrade;
    
    if (gateLocation != GATE_MIDDLE)
    {
        prizeH = h + dcos(90 * gateLocation);
        prizeK = k - dsin(90 * gateLocation);
        prizeH = round(prizeH);
        prizeK = round(prizeK);
        atoms[prizeH][prizeK] = scr48_GeneratePrizeAtom(gateItems[gate], gateLocation, gate, obscure);
    }
}

if (clueActive)
{
    scr48_RandomOverworldAtom();
    
    do
        scr48_NextOverworldAtom();
    until (atoms[h][k].enemyType == -1 && atoms[h][k].friendlyRole == -1 && atoms[h][k].startRoom == false && atoms[h][k].gateType == -1 && atoms[h][k].hole == false);
    
    saveItemType = atoms[h][k].itemType;
    saveHasHealthUpgrade = atoms[h][k].hasHealthUpgrade;
    
    if (instance_exists(atoms[h][k]))
        instance_destroy(atoms[h][k]);
    
    species = scr48_PlusWrap(species, NUM_FRIENDLIES - 1);
    clueLanguage = friendlyTypes[species].language;
    atoms[h][k] = scr48_GenerateFriendlyAtom(FRIENDLY_CLUE_GIVER, species, -1, -1, -1);
    atoms[h][k].itemType = saveItemType;
    atoms[h][k].hasHealthUpgrade = saveHasHealthUpgrade;
}

var finalRow = DUNGEON_START_ROW;
challengeRow0 = scrIRandomRange(DUNGEON_END_ROW - 2, DUNGEON_END_ROW - 1);
challengeRow1 = scrIRandomRange(DUNGEON_START_ROW + 1, DUNGEON_START_ROW + 2);

for (row = DUNGEON_START_ROW; row <= DUNGEON_END_ROW; row++)
{
    if (row == finalRow)
        atoms[DUNGEON_START_COL][row] = scr48_GenerateDungeonPrizeAtom();
    else if (row == challengeRow0)
        atoms[DUNGEON_START_COL][row] = scr48_GenerateDungeonChallengeAtom(dungeonItems[0]);
    else if (row == challengeRow1)
        atoms[DUNGEON_START_COL][row] = scr48_GenerateDungeonChallengeAtom(dungeonItems[1]);
    else
        atoms[DUNGEON_START_COL][row] = scr48_GenerateDungeonAtom();
}

if (itemGated == ITEM_TRANSLATOR && obscureKey == gateItems[GATE_TO_ITEM] && clueLanguage == LANG_ALIEN)
{
    futureState = STATE_GAME_OVER;
    exit;
}

if (!verify(o41_Game))
    exit;

depth = -5;
scr41_InitConstants();
scr41_InitEventConstants();
scr41_InitRewardConstants();
sub[0] = instance_create(x, y, o41_StructSubLevel);
sub[1] = instance_create(x, y, o41_StructSubLevel);
sub[2] = instance_create(x, y, o41_StructSubLevel);
sub[3] = instance_create(x, y, o41_StructSubLevel);
numSubLevels = 0;
subLevelWidth = false;
subLevelNumbers = false;
hexanDialogue = false;
hexanDialogueIndex = 0;
hexanSpecial = false;
hexanSpecialIndex = 0;
smoothPalette = false;
levelPlan = false;
ceilHeight = 0;
microMapLeft = o41_Game.microMapLeft;
microMapRight = o41_Game.microMapRight;
microMapLeftColor = o41_Game.microMapLeftColor;
microMapRightColor = o41_Game.microMapRightColor;
microColors = o41_Game.microColors;
microBGColor = o41_Game.microBGColor;
microPattern = o41_Game.microPattern;
microPatternCeil = o41_Game.microPatternCeil;
microColorTotal = o41_Game.microColorTotal;
zone = scr41_GetZone();

if (zone == ZONE_SNOW_GLOBE && o41_Game.eventTracker[EVENT_SNOW_GLOBE])
    instance_create(0, 0, o41_DustShowerMicro);

if (o41_Game.interior == rm41_SmallDustVillage && !o41_Game.microInterior)
    instance_create(0, 0, o41_DustShowerMicro);

microSeed = scr41_SetMicroSeed(5);
rewardRoll = scr41_GetRewardRoll(o41_Game.smallX, o41_Game.smallY);
enemyRoll = scrChoose(1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 6, 6, 7, 8, 9);
blockRoll = scrChoose("o", "a", "b", "c", "d", "e", "f");

if (o41_Game.microMapCeiling)
    rewardRoll = false;

if (o41_Game.shrinkZone == SHRINK_NO_REWARD)
    rewardRoll = false;

if (o41_Game.shrinkZone == SHRINK_ROOM)
{
    event_user(3);
    event_user(5);
    levelPlan = true;
}
else if (o41_Game.shrinkZone == SHRINK_ROOM_AUTO)
{
    if (is_array(o41_Game.manualMicroColors))
    {
        microColors = o41_Game.manualMicroColors;
        microColorTotal = array_length(microColors);
    }
    
    if (o41_Game.manualMicroBG != -1)
        microBGColor = o41_Game.manualMicroBG;
    
    if (is_array(o41_Game.manualMicroPattern))
        microPattern = o41_Game.manualMicroPattern;
    
    event_user(2);
    event_user(3);
    event_user(5);
    levelPlan = true;
}
else if (o41_Game.shrinkZone == SHRINK_LOCATION)
{
    numSubLevels = 1;
    subLevelWidth[0] = 72;
    var successful;
    
    if (!o41_Game.microInterior)
        successful = scr41_LevelLocation();
    else
        successful = scr41_LevelInterior();
    
    if (successful)
    {
        levelPlan = true;
    }
    else if (!successful)
    {
        rewardRoll = 0;
        event_user(0);
    }
    
    event_user(1);
    event_user(2);
    event_user(3);
    event_user(4);
    event_user(5);
}
else if (o41_Game.shrinkZone == SHRINK_PICKUP || o41_Game.shrinkZone == SHRINK_CREATURE || o41_Game.shrinkZone == SHRINK_NPC || o41_Game.shrinkZone == SHRINK_MOVING_PLATFORM)
{
    numSubLevels = 1;
    subLevelWidth[0] = 72;
    var successful;
    
    if (!o41_Game.microInterior)
        successful = scr41_LevelObject();
    else
        successful = scr41_LevelObjectInterior();
    
    if (successful)
        levelPlan = true;
    else if (!successful)
        event_user(0);
    
    event_user(1);
    event_user(2);
    event_user(3);
    event_user(4);
    event_user(5);
}
else
{
    event_user(0);
    event_user(1);
    event_user(2);
    event_user(3);
    event_user(4);
    event_user(5);
}

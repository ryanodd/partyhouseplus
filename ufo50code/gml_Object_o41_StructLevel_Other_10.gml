numSubLevels = 0;
subLevelWidth = false;
subLevelNumbers = false;
var totalLevelWidth = 0;
subIndex = 0;

do
{
    var rarity = scrChoose(COMMON, COMMON, COMMON, COMMON, COMMON, COMMON, COMMON, COMMON, COMMON, COMMON, COMMON, COMMON, UNCOMMON, UNCOMMON, UNCOMMON, RARE);
    
    if (o41_Game.shrinkZone == SHRINK_CREATURE || o41_Game.shrinkZone == SHRINK_NPC)
        rarity = COMMON;
    
    var map;
    
    if (rarity == COMMON)
    {
        if (!o41_Game.microInterior)
            map = scr41_LevelRandomCommon();
        else
            map = scr41_LevelRandomCommonInt();
    }
    
    if (rarity == UNCOMMON)
    {
        if (!o41_Game.microInterior)
            map = scr41_LevelRandomUncommon();
        else
            map = scr41_LevelRandomUncommonInt();
    }
    
    if (rarity == RARE)
    {
        if (!o41_Game.microInterior)
            map = scr41_LevelRandomRare();
        else
            map = scr41_LevelRandomRareInt();
    }
    
    sub[subIndex].map = map;
    numSubLevels++;
    totalLevelWidth += subLevelWidth[subIndex];
    subIndex++;
}
until (totalLevelWidth >= 72);

var st = scrChoose(1, numSubLevels - 2);

if (o41_Game.microAdvanceDirection == 1)
    st = 0;

if (o41_Game.microAdvanceDirection == -1)
    st = numSubLevels - 1;

sub[st].starting = true;
sub[scrIRandomRange(0, numSubLevels - 1)].reward = rewardRoll;

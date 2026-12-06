depth = -10;
respawnCount[0] = 0;
respawnCount[1] = 0;
menuSel = 0;
activate = false;
yesNo = -1;
yesNoWaiting = false;
surrenderingPlayer = 1;
mapName = "";
mapIndex = 0;
dispMapNameCount = 0;
areaX = 768;
areaY = 0;
screenWidth = 384;
screenHeight = 224;
areaWidth = screenWidth * 2;
areaHeight = screenHeight * 2;
set_view(1536, 224);
tMissionEnd = 0;
scrRandomize(3939);
musicTrig = false;
scrInputClear();
numLevels = 13;

for (i = 0; i < numLevels; i++)
    mapComplete[i] = 0;

with (o25_MapNode)
{
    var mb = instance_place(x, y, o25_MapBlocker);
    
    if (verify(mb))
    {
        mb.name = name;
        mb.indexNum = indexNum;
    }
}

scrLoadGame();
saveGameExists = mapComplete[0];
state = -4;
substate = 0;
versus = false;

if (inRecordOrPlayback())
{
    scr25_AttractMode();
}
else if (global.cheatID == 1)
{
    state = 0;
    areaX = 768;
    areaY = 0;
    areaWidth = screenWidth * 2;
    areaHeight = screenHeight * 2;
    set_view(areaX + screenWidth, areaY + screenHeight);
}
else if (global.numPlayers == 1)
{
    if (!newGameStarted)
    {
        state = -4;
        substate = 0;
        miscCount = 60;
        areaX = 384;
        areaY = 224;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
        set_view(areaX, areaY);
        scrResetSpeedRun();
    }
    else
    {
        state = 0;
        areaX = 768;
        areaY = 0;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 2;
        set_view(areaX + screenWidth, areaY + screenHeight);
        
        with (o25_MapNode)
        {
            if (o25__Game.mapComplete[indexNum] == 1)
            {
                type = 1;
                
                for (i = 0; i < 3; i++)
                {
                    obj = ant[i];
                    obj.sprite_index = s25_AntBlackSmall;
                }
                
                o25__Game.mapName = name;
                o25__Game.mapIndex = indexNum;
                
                with (o25_MapBlocker)
                {
                    if (indexNum == o25__Game.mapIndex)
                        instance_destroy();
                }
                
                with (o25_MapBlockerH)
                {
                    if (indexNum == o25__Game.mapIndex)
                        instance_destroy();
                }
            }
        }
    }
}
else
{
    scrBGM(bgm25_skirmish);
    state = 2;
    versus = true;
    areaX = 1536;
    areaY = 1792;
    areaWidth = screenWidth;
    areaHeight = screenHeight;
    set_view(areaX, areaY);
    instance_create(1600, 1920, o25_AntSelector);
    
    with (o25_AntSelector)
        skipFrame = true;
}

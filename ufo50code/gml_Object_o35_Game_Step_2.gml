if (instance_exists(oTextBox))
    exit;

if (instance_exists(oCutsceneControl))
    exit;

if ((gameState == UnknownEnum.Value_1 || (gameState == UnknownEnum.Value_2 && instance_exists(o35_Player))) && !instance_exists(o35__Enemy) && hp > 0)
{
    if (!finalBoss)
    {
        scr35_FightEnd();
    }
    else
    {
        scrBGM(bgm35_end);
        
        if (o35_Game.trueEnding)
        {
            scrWin(global.CHERRY_WIN);
            global.currCutscene = UnknownEnum.Value_4;
        }
        else
        {
            scrWin(global.GOLD_WIN);
            global.currCutscene = UnknownEnum.Value_3;
        }
        
        global.totalTurnCount += turnCount;
        scrSaveGame(0);
        instance_create(0, 0, oCutsceneControl);
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_4
}

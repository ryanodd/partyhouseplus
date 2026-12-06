if (!instance_exists(oTextBox))
{
    if (startBattle)
    {
        scr12_StartBattle();
        startBattle = false;
    }
    else if (activate)
    {
        if (scr12_InvCheckFor("DEVIL HORN"))
        {
            scrDrawTextBoxSplit(scrString("boss_scoria_01"));
            activate = false;
            o12__Game.battleType = 6;
            startBattle = true;
            o12_Player.canCheck = false;
        }
        else
        {
            scrDrawTextBoxSplit(scrString("boss_scoria_02"));
            activate = false;
        }
    }
}

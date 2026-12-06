if (startBattle)
{
    if (!instance_exists(oTextBox))
    {
        scr12_StartBattle();
        
        if (o12__Game.battleType != 99)
            alarm[0] = 60;
        
        startBattle = false;
    }
}
else if (activate)
{
    if (o12__Game.area == 109)
    {
        str1 = scrString("boss_alp_01");
        o12__Game.battleType = 1;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 112)
    {
        str1 = scrString("boss_lasher_01");
        o12__Game.battleType = 2;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 34)
    {
        str1 = scrString("boss_hornhead_01");
        o12__Game.battleType = 13;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 47)
    {
        str1 = scrString("boss_hyenajoe_01");
        o12__Game.battleType = 14;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 5)
    {
        str1 = scrString("boss_captain_01");
        o12__Game.battleType = 3;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 119)
    {
        str1 = scrString("boss_thunderbird_01");
        o12__Game.battleType = 18;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 129)
    {
        str1 = scrString("boss_mescalita_01");
        o12__Game.battleType = 7;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 132)
    {
        str1 = scrString("boss_pestilence_01");
        o12__Game.battleType = 8;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 133)
    {
        str1 = scrString("boss_war_01");
        o12__Game.battleType = 9;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 134)
    {
        var _partyCheckFor = scr12_PartyCheckFor(o12__Game.PTYPE_SNIPER);
        
        if (scr12_PartyCheckForAlive(_partyCheckFor))
            str1 = scrStringVal("boss_famine_01b", o12__Game.party[_partyCheckFor].name);
        else
            str1 = scrString("boss_famine_01");
        
        o12__Game.battleType = 10;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 135)
    {
        str1 = scrString("boss_death_01");
        o12__Game.battleType = 11;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
    else if (o12__Game.area == 143)
    {
        if (!instance_exists(oTextBox))
        {
            if (convo == 0)
                scrDrawTextBoxSplit(scrString("malus_01"));
            else if (convo == 1)
                scrDrawTextBoxOpenedSplit(scrString("malus_02"));
            else if (convo == 2)
                scrDrawTextBoxOpenedSplit(scrString("malus_03"));
            else if (convo == 3)
                scrDrawTextBoxOpenedSplit(scrString("malus_04"));
            else if (convo == 4)
                scrDrawTextBoxOpenedSplit(scrString("malus_05"));
            
            if (convo < 4)
            {
                convo++;
            }
            else
            {
                convo = 0;
                activate = false;
                o12__Game.battleType = 20;
                activate = false;
                startBattle = true;
            }
        }
    }
    else if (o12__Game.area == 145)
    {
        if (!instance_exists(oTextBox))
        {
            if (convo == 0)
                scrDrawTextBoxSplit(scrString("biggan_01"));
            else if (convo == 1)
                scrDrawTextBoxOpenedSplit(scrString("biggan_02"));
            else if (convo == 2)
                scrDrawTextBoxOpenedSplit(scrString("biggan_03"));
            else if (convo == 3)
                scrDrawTextBoxOpenedSplit(scrString("biggan_04"));
            else if (convo == 4)
                scrDrawTextBoxOpenedSplit(scrString("biggan_05"));
            
            if (convo < 4)
            {
                convo++;
            }
            else
            {
                convo = 0;
                activate = false;
                o12__Game.battleType = 12;
                activate = false;
                startBattle = true;
            }
        }
    }
    else if (o12__Game.area == 1)
    {
        str1 = "USE ME FOR TESTING!";
        o12__Game.battleType = 99;
        scrDrawTextBoxSplit(str1);
        activate = false;
        startBattle = true;
    }
}

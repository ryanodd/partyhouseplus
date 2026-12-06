function scr12_PartyLevelUpPerks(arg0, arg1)
{
    var _p = party[arg0];
    var _inBattle = arg1;
    
    if (_p.type == 1)
    {
        if (_p.level == 5)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_pistol2", _p.name), "", "");
            
            _p.perkPISTOL = 2;
        }
        else if (_p.level == 10)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_rifle2", _p.name), "", "");
            
            _p.perkRIFLE = 2;
        }
        else if (_p.level == 16)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_heavy1", _p.name), "", "");
            
            _p.perkHEAVY = 1;
        }
        else if (_p.level == 23)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_shotgun2", _p.name), "", "");
            
            _p.perkSHOTGUN = 2;
        }
        else if (_p.level == 31)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_rifle3", _p.name), "", "");
            
            _p.perkRIFLE = 3;
        }
        else if (_p.level == 40)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_heavy2", _p.name), "", "");
            
            _p.perkHEAVY = 2;
        }
        else if (_p.level == 50)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_harden", _p.name), "", "");
            
            scr12_SkillAdd("HARDEN", arg0);
        }
    }
    else if (_p.type == 2)
    {
        if (_p.level == 5)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_pistol1", _p.name), "", "");
            
            _p.perkPISTOL = 1;
        }
        else if (_p.level == 12)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit1", _p.name), "", "");
            
            _p.perkSPIRIT = 1;
        }
        else if (_p.level == 19)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit2", _p.name), "", "");
            
            _p.perkSPIRIT = 2;
        }
        else if (_p.level == 26)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_melee2", _p.name), "", "");
            
            _p.perkMELEE = 2;
        }
        else if (_p.level == 33)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit3", _p.name), "", "");
            
            _p.perkSPIRIT = 3;
        }
        else if (_p.level == 40)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit4", _p.name), "", "");
            
            _p.perkSPIRIT = 4;
        }
        else if (_p.level == 50)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit5", _p.name), "", "");
            
            _p.perkSPIRIT = 5;
        }
    }
    else if (_p.type == 3)
    {
        if (_p.level == 4)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_shield", _p.name), "", "");
            
            scr12_SkillAdd("SHIELD", arg0);
        }
        else if (_p.level == 8)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_doc2", _p.name), "", "");
            
            _p.perkDOC = 2;
        }
        else if (_p.level == 12)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_pistol2", _p.name), "", "");
            
            _p.perkPISTOL = 2;
        }
        else if (_p.level == 16)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_heal", _p.name), "", "");
            
            scr12_SkillAdd("HEAL", arg0);
        }
        else if (_p.level == 20)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_doc3", _p.name), "", "");
            
            _p.perkDOC = 3;
        }
        else if (_p.level == 26)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_anti", _p.name), "", "");
            
            scr12_SkillAdd("ANTI", arg0);
        }
        else if (_p.level == 32)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_heal2", _p.name), "", "");
            
            scr12_SkillAdd("HEAL2", arg0);
        }
        else if (_p.level == 38)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_pistol3", _p.name), "", "");
            
            _p.perkPISTOL = 3;
        }
        else if (_p.level == 44)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit1", _p.name), "", "");
            
            _p.perkSPIRIT = 1;
        }
        else if (_p.level == 50)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_doc4", _p.name), "", "");
            
            _p.perkDOC = 4;
        }
    }
    else if (_p.type == 4)
    {
        if (_p.level == 3)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_study", _p.name), "", "");
            
            scr12_SkillAdd("STUDY", arg0);
        }
        else if (_p.level == 9)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit1", _p.name), "", "");
            
            _p.perkSPIRIT = 1;
        }
        else if (_p.level == 16)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_melee2", _p.name), "", "");
            
            _p.perkMELEE = 2;
        }
        else if (_p.level == 24)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit2", _p.name), "", "");
            
            _p.perkSPIRIT = 2;
        }
        else if (_p.level == 33)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_dualw", _p.name), "", "");
            
            _p.perkDUALW = 1;
        }
        else if (_p.level == 43)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_melee3", _p.name), "", "");
            
            _p.perkMELEE = 3;
        }
        else if (_p.level == 50)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit3", _p.name), "", "");
            
            _p.perkSPIRIT = 3;
        }
    }
    else if (_p.type == 5)
    {
        if (_p.level == 2)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_pilfer", _p.name), "", "");
            
            scr12_SkillAdd("PILFER", arg0);
        }
        else if (_p.level == 10)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_rifle2", _p.name), "", "");
            
            _p.perkRIFLE = 2;
        }
        else if (_p.level == 18)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_conceal", _p.name), "", "");
            
            scr12_SkillAdd("CONCEAL", arg0);
        }
        else if (_p.level == 26)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_rifle3", _p.name), "", "");
            
            _p.perkRIFLE = 3;
        }
        else if (_p.level == 34)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_execute", _p.name), "", "");
            
            scr12_SkillAdd("EXECUTE", arg0);
        }
        else if (_p.level == 42)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_rifle4", _p.name), "", "");
            
            _p.perkRIFLE = 4;
        }
        else if (_p.level == 50)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_rifle5", _p.name), "", "");
            
            _p.perkRIFLE = 5;
        }
    }
    else if (_p.type == 6)
    {
        if (_p.level == 6)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_pistol2", _p.name), "", "");
            
            _p.perkPISTOL = 2;
        }
        else if (_p.level == 10)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_bribe", _p.name), "", "");
            
            scr12_SkillAdd("BRIBE", arg0);
        }
        else if (_p.level == 12)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_heavy1", _p.name), "", "");
            
            _p.perkHEAVY = 1;
        }
        else if (_p.level == 18)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_shotgun2", _p.name), "", "");
            
            _p.perkSHOTGUN = 2;
        }
        else if (_p.level == 24)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_shotgun3", _p.name), "", "");
            
            _p.perkSHOTGUN = 3;
        }
        else if (_p.level == 30)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_heavy2", _p.name), "", "");
            
            _p.perkHEAVY = 2;
        }
        else if (_p.level == 36)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_heavy3", _p.name), "", "");
            
            _p.perkHEAVY = 3;
        }
        else if (_p.level == 42)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_shotgun4", _p.name), "", "");
            
            _p.perkSHOTGUN = 4;
        }
        else if (_p.level == 50)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_heavy4", _p.name), "", "");
            
            _p.perkHEAVY = 4;
        }
    }
    else if (_p.type == 7)
    {
        if (_p.level == 5)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_2step", _p.name), "", "");
            
            scr12_SkillAdd("2STEP", arg0);
        }
        else if (_p.level == 8)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit1", _p.name), "", "");
            
            _p.perkSPIRIT = 1;
        }
        else if (_p.level == 12)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_tango", _p.name), "", "");
            
            scr12_SkillAdd("TANGO", arg0);
        }
        else if (_p.level == 18)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_doc1", _p.name), "", "");
            
            _p.perkDOC = 1;
        }
        else if (_p.level == 24)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_waltz", _p.name), "", "");
            
            scr12_SkillAdd("WALTZ", arg0);
        }
        else if (_p.level == 30)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_pistol2", _p.name), "", "");
            
            _p.perkPISTOL = 2;
        }
        else if (_p.level == 36)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_spirit2", _p.name), "", "");
            
            _p.perkSPIRIT = 2;
        }
        else if (_p.level == 42)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_doc2", _p.name), "", "");
            
            _p.perkDOC = 2;
        }
        else if (_p.level == 50)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_pistol3", _p.name), "", "");
            
            _p.perkPISTOL = 3;
        }
    }
    else if (_p.type == 8)
    {
        if (_p.level == 3)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("learned_forage", _p.name), "", "");
            
            scr12_SkillAdd("FORAGE", arg0);
        }
        else if (_p.level == 5)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_melee2", _p.name), "", "");
            
            _p.perkMELEE = 2;
        }
        else if (_p.level == 10)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_survive1", _p.name), "", "");
            
            _p.perkSURVIVE = 1;
        }
        else if (_p.level == 15)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_melee3", _p.name), "", "");
            
            _p.perkMELEE = 3;
        }
        else if (_p.level == 20)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_melee4", _p.name), "", "");
            
            _p.perkMELEE = 4;
        }
        else if (_p.level == 30)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_survive2", _p.name), "", "");
            
            _p.perkSURVIVE = 2;
        }
        else if (_p.level == 40)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_survive3", _p.name), "", "");
            
            _p.perkSURVIVE = 3;
        }
        else if (_p.level == 50)
        {
            if (_inBattle)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("gained_melee5", _p.name), "", "");
            
            _p.perkMELEE = 5;
        }
    }
}

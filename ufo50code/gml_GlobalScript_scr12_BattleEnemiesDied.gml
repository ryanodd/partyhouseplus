function scr12_BattleEnemiesDied()
{
    if (!instance_exists(o12__Game))
        exit;
    
    with (o12_battleEnemy)
    {
        if (hp <= 0)
        {
            if (name == "BAD BETTY")
            {
                o12__Game.substate = 1000;
            }
            else if (name == "SHAPESHIFT")
            {
                o12__Game.substate = 1010;
            }
            else if (name == "SCORIA WORM")
            {
                o12__Game.substate = 1020;
            }
            else if (name == "MESCALITA")
            {
                o12__Game.substate = 1030;
            }
            else if (name == "GOBBLER")
            {
                o12__Game.substate = 1040;
            }
            else if (name == "HYENA JOE")
            {
                o12__Game.substate = 1050;
            }
            else if (name == "PESTILENCE")
            {
                o12__Game.substate = 1060;
            }
            else if (name == "WAR")
            {
                o12__Game.substate = 1070;
            }
            else if (name == "FAMINE")
            {
                o12__Game.substate = 1080;
            }
            else if (name == "DEATH")
            {
                o12__Game.substate = 1090;
            }
            else if (name == "THUNDERBIRD")
            {
                o12__Game.substate = 1100;
            }
            else if (name == "POSSUM")
            {
                o12__Game.substate = 1110;
            }
            else if (name == "BIGGAN")
            {
                o12__Game.substate = 1120;
            }
            else if (name == "DARK LORD")
            {
                o12__Game.substate = 1130;
            }
            else
            {
                if (name == "D.CAPTAIN")
                    o12__Game.storyFort = 1;
                else if (name == "XAFAN")
                    o12__Game.storyHornHead = 1;
                
                kill = true;
                o12__Game.enemies[battleID] = -4;
                var _height = sprite_height;
                
                with (o12__Game)
                {
                    if (miscCount < (_height + 80))
                        miscCount = _height + 40;
                    
                    if (substate < 1000)
                        substate = GAMESTATE_BATTLE_WAIT_FOR_MONSTERS_TO_DIE;
                }
            }
        }
    }
}

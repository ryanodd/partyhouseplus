function scr12_BattleMoveNext()
{
    allMoved = true;
    
    for (var i = 0; i < numPlayers; i++)
    {
        if (party[i].moved)
            continue;
        
        allMoved = false;
        shotTimer = 0;
        party[i].turnCount += party[i].spd + scr12_ItemStatBonus(i, ITEM_STAT_SHOES);
        
        if (party[i].hp < 1)
        {
            party[i].moved = true;
            exit;
        }
        
        if (battleParty[i].stunned)
        {
            party[i].moved = true;
            exit;
        }
        
        if (party[i].turnCount >= battleTurnThresh)
        {
            currPlayer = i;
            battleParty[currPlayer].state = 1;
            
            if (battleParty[currPlayer].action == 0 && battleParty[currPlayer].reload)
            {
                scrSfx(soundReload, 60);
                player = party[currPlayer];
                scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrStringVal("battle_player_reload", player.name, player.rightHand), 43, 2);
                battleParty[currPlayer].reload = false;
                player.moved = true;
                substate = 33;
                exit;
            }
            
            if (battleParty[currPlayer].action == 0)
            {
                currShot = 0;
                maxShots = 1;
                
                for (var ii = 0; ii < 12; ii++)
                    shots[ii] = 0;
                
                damage = 0;
                domHand = party[currPlayer].rightHand;
                
                if (party[currPlayer].perkONEARM)
                    domHand = party[currPlayer].leftHand;
                
                if (party[currPlayer].rightHand == "c SCORPION")
                {
                    n = rand(0, 64);
                    obj = instance_create(viewx + 64 + 96 + n + 8, viewyBot - 26, o12_skillCrit);
                    
                    if (battleParty[currPlayer].focus)
                        obj.sprite_index = s12_skillCritLong;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                }
                else if (party[currPlayer].rightHand == "j WOOD" || party[currPlayer].rightHand == "j RECURVE" || party[currPlayer].rightHand == "j EAGLE")
                {
                    n = rand(0, 64);
                    
                    if (party[currPlayer].type == 2)
                    {
                        obj = instance_create(viewx + 64 + 96 + n, viewyBot - 26, o12_skillHit);
                        obj.sprite_index = s12_skillHitShort;
                        
                        if (battleParty[currPlayer].blind)
                            obj.visible = false;
                        
                        obj = instance_create(viewx + 64 + 96 + n + 8, viewyBot - 26, o12_skillCrit);
                        
                        if (battleParty[currPlayer].focus)
                            obj.sprite_index = s12_skillCritLong;
                        
                        if (battleParty[currPlayer].blind)
                            obj.visible = false;
                    }
                    else
                    {
                        obj = instance_create(viewx + 64 + 96 + n + 8, viewyBot - 26, o12_skillCrit);
                        
                        if (battleParty[currPlayer].focus)
                            obj.sprite_index = s12_skillCritLong;
                        
                        if (battleParty[currPlayer].blind)
                            obj.visible = false;
                    }
                }
                else if (scr12_ItemCheckType(party[currPlayer].rightHand) == "SHOTGUN")
                {
                    n = rand(0, 64);
                    obj = instance_create(viewx + 64 + 64 + n, viewyBot - 26, o12_skillHit);
                    obj.sprite_index = s12_skillHitLong;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                }
                else if (scr12_ItemCheckType(party[currPlayer].rightHand) == "RIFLE")
                {
                    n = rand(0, 64);
                    obj = instance_create(viewx + 64 + 96 + n, viewyBot - 26, o12_skillHit);
                    obj.sprite_index = s12_skillHitShort;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    obj = instance_create(viewx + 64 + 96 + n + 8, viewyBot - 26, o12_skillCrit);
                    
                    if (battleParty[currPlayer].focus)
                        obj.sprite_index = s12_skillCritLong;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                }
                else if (scr12_ItemCheckType(party[currPlayer].rightHand) == "HEAVY")
                {
                    n = rand(0, 64);
                    obj = instance_create(viewx + 64 + 64 + n, viewyBot - 26, o12_skillHit);
                    obj.sprite_index = s12_skillHitHold;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    maxShots = 8;
                }
                else if (party[currPlayer].rightHand != "" && party[currPlayer].leftHand != "")
                {
                    maxShots = 0;
                    shotsRight = 0;
                    shotsLeft = 0;
                    
                    if (party[currPlayer].rightHand == "a DRAGOON" || party[currPlayer].rightHand == "a PEACEMKR" || party[currPlayer].rightHand == "a HELLFANG")
                    {
                        shotsRight = 3;
                        maxShots += shotsRight;
                    }
                    else if (party[currPlayer].rightHand == "a PEPPRBOX" || party[currPlayer].rightHand == "a SIDEWIND")
                    {
                        shotsRight = 2;
                        maxShots += shotsRight;
                    }
                    else
                    {
                        shotsRight = 1;
                        maxShots += shotsRight;
                    }
                    
                    if (party[currPlayer].leftHand == "a DRAGOON" || party[currPlayer].leftHand == "a PEACEMKR" || party[currPlayer].leftHand == "a HELLFANG")
                    {
                        shotsLeft = 3;
                        maxShots += shotsLeft;
                    }
                    else if (party[currPlayer].leftHand == "a PEPPRBOX" || party[currPlayer].leftHand == "a SIDEWIND")
                    {
                        shotsLeft = 2;
                        maxShots += shotsLeft;
                    }
                    else
                    {
                        shotsLeft = 1;
                        maxShots += shotsLeft;
                    }
                    
                    if (maxShots < 6)
                    {
                        tx = 64;
                        nn = 48;
                    }
                    else
                    {
                        tx = 32;
                        nn = 40;
                    }
                    
                    for (var _shots = 0; _shots < maxShots; _shots++)
                    {
                        n = rand(0, 16);
                        obj = instance_create(viewx + 64 + tx + n + (nn * _shots), viewyBot - 26, o12_skillHit);
                        obj.sprite_index = s12_skillHitShort;
                        
                        if (battleParty[currPlayer].blind)
                            obj.visible = false;
                        
                        obj = instance_create(viewx + 64 + tx + n + (nn * _shots) + 8, viewyBot - 26, o12_skillCrit);
                        
                        if (battleParty[currPlayer].focus)
                            obj.sprite_index = s12_skillCritLong;
                        
                        if (battleParty[currPlayer].blind)
                            obj.visible = false;
                    }
                }
                else if (domHand == "a DRAGOON" || domHand == "a PEACEMKR" || domHand == "a HELLFANG")
                {
                    maxShots = 3;
                    n = rand(0, 12);
                    obj = instance_create(viewx + 64 + 64 + n, viewyBot - 26, o12_skillHit);
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    obj = instance_create(viewx + 64 + 64 + n + 16, viewyBot - 26, o12_skillCrit);
                    
                    if (battleParty[currPlayer].focus)
                        obj.sprite_index = s12_skillCritLong;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    n = rand(44, 76);
                    obj = instance_create(viewx + 64 + 64 + n, viewyBot - 26, o12_skillHit);
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    obj = instance_create(viewx + 64 + 64 + n + 16, viewyBot - 26, o12_skillCrit);
                    
                    if (battleParty[currPlayer].focus)
                        obj.sprite_index = s12_skillCritLong;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    n = rand(108, 140);
                    obj = instance_create(viewx + 64 + 64 + n, viewyBot - 26, o12_skillHit);
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    obj = instance_create(viewx + 64 + 64 + n + 16, viewyBot - 26, o12_skillCrit);
                    
                    if (battleParty[currPlayer].focus)
                        obj.sprite_index = s12_skillCritLong;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                }
                else if (domHand == "a PEPPRBOX" || domHand == "a SIDEWIND")
                {
                    maxShots = 2;
                    n = rand(0, 24);
                    obj = instance_create(viewx + 64 + 64 + n, viewyBot - 26, o12_skillHit);
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    obj = instance_create(viewx + 64 + 64 + n + 16, viewyBot - 26, o12_skillCrit);
                    
                    if (battleParty[currPlayer].focus)
                        obj.sprite_index = s12_skillCritLong;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    n = rand(64, 88);
                    obj = instance_create(viewx + 64 + 64 + n, viewyBot - 26, o12_skillHit);
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    obj = instance_create(viewx + 64 + 64 + n + 16, viewyBot - 26, o12_skillCrit);
                    
                    if (battleParty[currPlayer].focus)
                        obj.sprite_index = s12_skillCritLong;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                }
                else
                {
                    n = rand(0, 64);
                    obj = instance_create(viewx + 64 + 64 + n, viewyBot - 26, o12_skillHit);
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                    
                    obj = instance_create(viewx + 64 + 64 + n + 16, viewyBot - 26, o12_skillCrit);
                    
                    if (battleParty[currPlayer].focus)
                        obj.sprite_index = s12_skillCritLong;
                    
                    if (battleParty[currPlayer].blind)
                        obj.visible = false;
                }
                
                if (battleParty[currPlayer].confused)
                {
                    with (o12_skillCheck)
                        moving = true;
                }
                
                obj = instance_create(viewx + 64, viewyBot - 32, o12_skillAim);
                
                if (party[currPlayer].perkDOG == 1 || battleParty[currPlayer].berserk)
                    obj.visible = false;
                
                substate = 3;
                exit;
            }
            
            if (battleParty[currPlayer].action == 1)
            {
                player = party[currPlayer];
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_defensive_position", player.name), "", "");
                battleParty[currPlayer].defend = true;
                player.moved = true;
                substate = 33;
                exit;
            }
            
            if (battleParty[currPlayer].action == 2)
            {
                player = party[currPlayer];
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_starts_running", player.name), "", "");
                battleParty[currPlayer].run = true;
                player.moved = true;
                substate = 33;
                exit;
            }
            
            if (battleParty[currPlayer].action == 3)
            {
                substate = 310;
                exit;
            }
            
            if (battleParty[currPlayer].action == 4)
            {
                substate = 410;
                exit;
            }
        }
    }
    
    scr12_BattleEnemyMove();
}
